import Link from "next/link";
import { connection } from "next/server";
import { notFound, redirect } from "next/navigation";
import { Suspense } from "react";
import { createClient } from "@/lib/supabase/server";
import { buenosAiresDayStart } from "@/lib/review-date";
import { StudySession, type StudyCard } from "./study-session";

type DeckStudyPageProps = {
  params: Promise<{ id: string }>;
};

export default function DeckStudyPage({ params }: DeckStudyPageProps) {
  return (
    <Suspense fallback={<StudyPageFallback />}>
      <DeckStudyContent params={params} />
    </Suspense>
  );
}

async function DeckStudyContent({ params }: DeckStudyPageProps) {
  await connection();
  const { id } = await params;
  const supabase = await createClient();
  const { data: claimsData, error: claimsError } =
    await supabase.auth.getClaims();

  if (claimsError) {
    throw claimsError;
  }

  const userId = claimsData?.claims.sub;

  if (typeof userId !== "string") {
    redirect("/login");
  }

  const { data: deck, error: deckError } = await supabase
    .from("decks")
    .select("id, name")
    .eq("id", id)
    .maybeSingle();

  if (deckError) {
    throw deckError;
  }

  if (!deck) {
    notFound();
  }

  const { data: cards, error: cardsError } = await supabase
    .from("cards")
    .select("id, term, meaning_es, meaning_en, example_en, example_es")
    .eq("deck_id", deck.id)
    .order("term");

  if (cardsError) {
    throw cardsError;
  }

  let initialCards: StudyCard[] = [];

  if (cards.length > 0) {
    const { data: progress, error: progressError } = await supabase
      .from("progress")
      .select("card_id, interval_days, next_review")
      .eq("user_id", userId)
      .in(
        "card_id",
        cards.map((card) => card.id),
      );

    if (progressError) {
      throw progressError;
    }

    const progressByCard = new Map(
      progress.map((item) => [item.card_id, item]),
    );
    const tomorrowStart = buenosAiresDayStart(1).getTime();
    const newCards: StudyCard[] = [];
    const dueCards: StudyCard[] = [];

    for (const card of cards) {
      const savedProgress = progressByCard.get(card.id);
      const studyCard: StudyCard = {
        ...card,
        intervalDays: savedProgress?.interval_days ?? 0,
      };

      if (!savedProgress) {
        newCards.push(studyCard);
      } else if (new Date(savedProgress.next_review).getTime() < tomorrowStart) {
        dueCards.push(studyCard);
      }
    }

    initialCards = [...newCards, ...dueCards];
  }

  return (
    <main className="min-h-screen px-5 py-8 sm:px-8 sm:py-10">
      <div className="mx-auto max-w-4xl">
        <Link
          className="inline-flex rounded-lg py-2 text-sm font-medium text-[#536159] transition hover:text-[#23644d] focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-[#23644d]"
          href="/decks"
        >
          ← Volver a los mazos
        </Link>
        <StudySession
          deckId={deck.id}
          deckName={deck.name}
          initialCards={initialCards}
        />
      </div>
    </main>
  );
}

function StudyPageFallback() {
  return <main className="min-h-screen" aria-busy="true" />;
}
