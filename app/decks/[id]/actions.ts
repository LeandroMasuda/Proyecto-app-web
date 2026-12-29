"use server";

import { createClient } from "@/lib/supabase/server";
import { buenosAiresDayStart } from "@/lib/review-date";

type ReviewRating = "again" | "hard" | "easy";

type SaveReviewResult =
  | { error: string }
  | { intervalDays: number; nextReview: string };

const UUID_PATTERN =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;

function elapsedMilliseconds(start: number) {
  return Math.round((performance.now() - start) * 100) / 100;
}

export async function saveReview(
  deckId: string,
  cardId: string,
  rating: ReviewRating,
): Promise<SaveReviewResult> {
  const actionStarted = performance.now();
  const timing = {
    sessionMs: null as number | null,
    cardReadMs: null as number | null,
    progressReadMs: null as number | null,
    readTotalMs: null as number | null,
    upsertMs: null as number | null,
    revalidationMs: null as number | null,
  };

  try {
    if (
      !UUID_PATTERN.test(deckId) ||
      !UUID_PATTERN.test(cardId) ||
      !["again", "hard", "easy"].includes(rating)
    ) {
      return {
        error: "La respuesta no es válida. Actualizá la página e intentá de nuevo.",
      };
    }

    const sessionStarted = performance.now();
    const supabase = await createClient();
    const { data: claimsData, error: claimsError } =
      await supabase.auth.getClaims();
    timing.sessionMs = elapsedMilliseconds(sessionStarted);

    if (claimsError) {
      throw claimsError;
    }

    const userId = claimsData?.claims.sub;

    if (typeof userId !== "string" || !UUID_PATTERN.test(userId)) {
      return { error: "Tu sesión venció. Iniciá sesión nuevamente." };
    }

    const cardReadStarted = performance.now();
    const { data: card, error: cardError } = await supabase
      .from("cards")
      .select("id")
      .eq("id", cardId)
      .eq("deck_id", deckId)
      .maybeSingle();
    timing.cardReadMs = elapsedMilliseconds(cardReadStarted);

    if (cardError) {
      throw cardError;
    }

    if (!card) {
      return { error: "No se encontró la carta de este mazo." };
    }

    const progressReadStarted = performance.now();
    const { data: existingProgress, error: progressError } = await supabase
      .from("progress")
      .select("interval_days")
      .eq("user_id", userId)
      .eq("card_id", cardId)
      .maybeSingle();
    timing.progressReadMs = elapsedMilliseconds(progressReadStarted);
    timing.readTotalMs =
      (timing.cardReadMs ?? 0) + (timing.progressReadMs ?? 0);

    if (progressError) {
      throw progressError;
    }

    const previousInterval = existingProgress?.interval_days ?? 0;
    const intervalDays =
      rating === "again"
        ? 0
        : rating === "hard"
          ? 1
          : Math.max(2, previousInterval * 2);
    const nextReview = buenosAiresDayStart(intervalDays).toISOString();

    const upsertStarted = performance.now();
    const { error: upsertError } = await supabase.from("progress").upsert(
      {
        user_id: userId,
        card_id: cardId,
        interval_days: intervalDays,
        next_review: nextReview,
      },
      { onConflict: "user_id,card_id" },
    );
    timing.upsertMs = elapsedMilliseconds(upsertStarted);

    if (upsertError) {
      throw upsertError;
    }

    return { intervalDays, nextReview };
  } finally {
    if (process.env.NODE_ENV !== "production") {
      console.info("[review-timing]", {
        ...timing,
        serverTotalMs: elapsedMilliseconds(actionStarted),
      });
    }
  }
}
