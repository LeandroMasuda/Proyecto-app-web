"use server";

import { createClient } from "@/lib/supabase/server";
import { buenosAiresDayStart } from "@/lib/review-date";

type ReviewRating = "again" | "hard" | "easy";

type SaveReviewResult =
  | { error: string }
  | { intervalDays: number; nextReview: string };

const UUID_PATTERN =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;

export async function saveReview(
  deckId: string,
  cardId: string,
  rating: ReviewRating,
): Promise<SaveReviewResult> {
  if (
    !UUID_PATTERN.test(deckId) ||
    !UUID_PATTERN.test(cardId) ||
    !["again", "hard", "easy"].includes(rating)
  ) {
    return { error: "La respuesta no es válida. Actualizá la página e intentá de nuevo." };
  }

  const supabase = await createClient();
  const { data: claimsData, error: claimsError } =
    await supabase.auth.getClaims();

  if (claimsError) {
    throw claimsError;
  }

  const userId = claimsData?.claims.sub;

  if (typeof userId !== "string" || !UUID_PATTERN.test(userId)) {
    return { error: "Tu sesión venció. Iniciá sesión nuevamente." };
  }

  const { data: card, error: cardError } = await supabase
    .from("cards")
    .select("id")
    .eq("id", cardId)
    .eq("deck_id", deckId)
    .maybeSingle();

  if (cardError) {
    throw cardError;
  }

  if (!card) {
    return { error: "No se encontró la carta de este mazo." };
  }

  const { data: existingProgress, error: progressError } = await supabase
    .from("progress")
    .select("interval_days")
    .eq("user_id", userId)
    .eq("card_id", cardId)
    .maybeSingle();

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

  const { error: upsertError } = await supabase.from("progress").upsert(
    {
      user_id: userId,
      card_id: cardId,
      interval_days: intervalDays,
      next_review: nextReview,
    },
    { onConflict: "user_id,card_id" },
  );

  if (upsertError) {
    throw upsertError;
  }

  return { intervalDays, nextReview };
}
