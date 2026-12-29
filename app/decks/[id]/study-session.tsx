"use client";

import { useState } from "react";
import { saveReview } from "./actions";

export type StudyCard = {
  id: string;
  term: string;
  meaning_es: string;
  meaning_en: string;
  example_en: string;
  example_es: string;
  intervalDays: number;
};

type StudySessionProps = {
  deckId: string;
  deckName: string;
  initialCards: StudyCard[];
};

type ReviewRating = "again" | "hard" | "easy";

const reviewButtons: {
  rating: ReviewRating;
  label: string;
  interval: string;
  className: string;
}[] = [
  {
    rating: "again",
    label: "No la sabía",
    interval: "Repite hoy",
    className:
      "border-[#edc6b7] text-[#9b472d] hover:bg-[#fff5f1] focus-visible:outline-[#9b472d]",
  },
  {
    rating: "hard",
    label: "Me costó",
    interval: "Mañana",
    className:
      "border-[#ead9ad] text-[#806317] hover:bg-[#fffaf0] focus-visible:outline-[#806317]",
  },
  {
    rating: "easy",
    label: "Fácil",
    interval: "Duplica el intervalo",
    className:
      "border-[#bdd7c2] text-[#23644d] hover:bg-[#f0f8f1] focus-visible:outline-[#23644d]",
  },
];

export function StudySession({
  deckId,
  deckName,
  initialCards,
}: StudySessionProps) {
  const [queue, setQueue] = useState(initialCards);
  const [isFlipped, setIsFlipped] = useState(false);
  const [isSaving, setIsSaving] = useState(false);
  const [saveError, setSaveError] = useState<string | null>(null);
  const card = queue[0];

  async function answer(rating: ReviewRating) {
    if (!card || isSaving) {
      return;
    }

    setIsSaving(true);
    setSaveError(null);

    const requestStarted = performance.now();

    try {
      const result = await saveReview(deckId, card.id, rating);

      if ("error" in result) {
        setSaveError(result.error);
        return;
      }

      setQueue((currentQueue) => {
        const nextQueue = currentQueue.slice(1);

        if (rating === "again") {
          nextQueue.push({ ...card, intervalDays: result.intervalDays });
        }

        return nextQueue;
      });
      setIsFlipped(false);
    } catch (error) {
      setSaveError(
        error instanceof Error
          ? `No se pudo guardar la respuesta: ${error.message}`
          : "No se pudo guardar la respuesta. Intentá de nuevo.",
      );
    } finally {
      if (process.env.NODE_ENV !== "production") {
        console.info("[review-timing-client]", {
          roundTripMs:
            Math.round((performance.now() - requestStarted) * 100) / 100,
        });
      }
      setIsSaving(false);
    }
  }

  return (
    <section className="pt-8 sm:pt-12">
      <div>
        <p className="text-sm font-semibold uppercase tracking-[0.16em] text-[#23644d]">
          Sesión de estudio
        </p>
        <h1 className="mt-3 text-3xl font-semibold tracking-tight sm:text-4xl">
          {deckName}
        </h1>
      </div>

      {card ? (
        <>
          <div className="mt-8 flex items-center justify-between gap-4 text-sm text-[#65716a]">
            <span>{queue.length} {queue.length === 1 ? "carta pendiente" : "cartas pendientes"}</span>
            <span>{isFlipped ? "Respuesta" : "Término"}</span>
          </div>

          <article className="mt-6 rounded-3xl border border-[#dfe4dc] bg-white px-6 py-10 shadow-[0_24px_70px_-48px_rgba(24,33,28,0.4)] sm:px-12 sm:py-14">
            {!isFlipped ? (
              <div className="flex min-h-64 flex-col items-center justify-center text-center">
                <p className="text-xs font-semibold uppercase tracking-[0.18em] text-[#89938c]">
                  Término en inglés
                </p>
                <h2 className="mt-5 break-words text-4xl font-semibold tracking-tight sm:text-5xl">
                  {card.term}
                </h2>
                <button
                  className="mt-9 rounded-xl bg-[#23644d] px-6 py-3 font-semibold text-white transition hover:bg-[#194d3a] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#23644d]"
                  onClick={() => setIsFlipped(true)}
                  type="button"
                >
                  Dar vuelta
                </button>
              </div>
            ) : (
              <>
                <div className="border-b border-[#edf0eb] pb-7">
                  <p className="text-xs font-semibold uppercase tracking-[0.16em] text-[#89938c]">
                    {card.term}
                  </p>
                  <div className="mt-5 grid gap-5 sm:grid-cols-2">
                    <div>
                      <p className="text-xs font-semibold uppercase tracking-[0.14em] text-[#89938c]">
                        Significado en español
                      </p>
                      <p className="mt-2 leading-7 text-[#26352b]">
                        {card.meaning_es}
                      </p>
                    </div>
                    <div>
                      <p className="text-xs font-semibold uppercase tracking-[0.14em] text-[#89938c]">
                        Meaning in English
                      </p>
                      <p className="mt-2 leading-7 text-[#26352b]">
                        {card.meaning_en}
                      </p>
                    </div>
                  </div>
                </div>

                <div className="pt-7">
                  <p className="text-xs font-semibold uppercase tracking-[0.14em] text-[#89938c]">
                    Ejemplo
                  </p>
                  <blockquote className="mt-3 text-lg font-medium leading-7 text-[#26352b]">
                    “{card.example_en}”
                  </blockquote>
                  <p className="mt-2 leading-7 text-[#65716a]">
                    {card.example_es}
                  </p>
                </div>

                <div className="mt-8 border-t border-[#edf0eb] pt-6">
                  <p className="mb-4 text-sm font-medium text-[#536159]">
                    ¿Cómo te fue con esta carta?
                  </p>
                  <div className="grid gap-3 sm:grid-cols-3">
                    {reviewButtons.map((button) => (
                      <button
                        className={`rounded-xl border bg-white px-4 py-3 text-left transition disabled:cursor-wait disabled:opacity-60 focus-visible:outline-2 focus-visible:outline-offset-2 ${button.className}`}
                        disabled={isSaving}
                        key={button.rating}
                        onClick={() => answer(button.rating)}
                        type="button"
                      >
                        <span className="block font-semibold">
                          {button.label}
                        </span>
                        <span className="mt-1 block text-xs opacity-80">
                          {button.rating === "easy"
                            ? `${button.interval} (mín. 2 días)`
                            : button.interval}
                        </span>
                      </button>
                    ))}
                  </div>
                  {saveError ? (
                    <p className="mt-4 text-sm text-red-800" role="alert">
                      {saveError}
                    </p>
                  ) : null}
                  {isSaving ? (
                    <p className="mt-4 text-sm text-[#65716a]" role="status">
                      Guardando tu respuesta…
                    </p>
                  ) : null}
                </div>
              </>
            )}
          </article>
        </>
      ) : (
        <div className="mt-8 rounded-3xl border border-[#dfe4dc] bg-white px-6 py-12 text-center shadow-[0_24px_70px_-48px_rgba(24,33,28,0.4)] sm:px-12">
          <p className="text-sm font-semibold uppercase tracking-[0.16em] text-[#23644d]">
            Sesión completa
          </p>
          <h2 className="mt-4 text-3xl font-semibold tracking-tight">
            ¡Terminaste por hoy!
          </h2>
          <p className="mx-auto mt-3 max-w-md leading-7 text-[#65716a]">
            No quedan cartas nuevas ni repasos pendientes para este mazo.
            Volvé mañana para continuar.
          </p>
        </div>
      )}
    </section>
  );
}
