import { connection } from "next/server";
import Link from "next/link";
import { redirect } from "next/navigation";
import { Suspense } from "react";
import { signOut } from "@/app/actions";
import { createClient } from "@/lib/supabase/server";

export default function DecksPage() {
  return (
    <Suspense fallback={<DecksPageFallback />}>
      <DecksContent />
    </Suspense>
  );
}

async function DecksContent() {
  await connection();
  const supabase = await createClient();
  const { data, error: claimsError } = await supabase.auth.getClaims();

  if (claimsError) {
    throw claimsError;
  }

  if (!data?.claims) {
    redirect("/login");
  }

  const { data: decks, error } = await supabase
    .from("decks")
    .select("id, name")
    .order("name");

  return (
    <main className="min-h-screen px-5 py-8 sm:px-8 sm:py-12">
      <div className="mx-auto max-w-5xl">
        <header className="flex items-center justify-between border-b border-[#dfe4dc] pb-6">
          <Link className="text-sm font-bold tracking-wide text-[#23644d]" href="/">
            INGLÉS TÉCNICO
          </Link>
          <form action={signOut}>
            <button
              className="rounded-lg px-3 py-2 text-sm font-medium text-[#536159] transition hover:bg-white hover:text-[#18211c]"
              type="submit"
            >
              Cerrar sesión
            </button>
          </form>
        </header>

        <section className="pt-12 sm:pt-16">
          <p className="text-sm font-semibold uppercase tracking-[0.16em] text-[#23644d]">
            Tu biblioteca
          </p>
          <h1 className="mt-3 text-4xl font-semibold tracking-tight sm:text-5xl">
            Mazos de estudio
          </h1>
          <p className="mt-4 max-w-2xl leading-7 text-[#65716a]">
            Elegí un tema y aprendé el vocabulario técnico de informática, una
            carta a la vez.
          </p>
        </section>

        {error ? (
          <p
            className="mt-10 rounded-xl border border-red-200 bg-red-50 px-5 py-4 text-sm text-red-800"
            role="alert"
          >
            No se pudieron cargar los mazos: {error.message}
          </p>
        ) : decks.length === 0 ? (
          <p className="mt-10 rounded-xl border border-[#dfe4dc] bg-white px-5 py-4 text-sm text-[#65716a]">
            Todavía no hay mazos disponibles.
          </p>
        ) : (
          <ul className="mt-10 grid gap-4 sm:grid-cols-2">
            {decks.map((deck) => (
              <li key={deck.id}>
                <Link
                  className="block rounded-2xl border border-[#dfe4dc] bg-white p-6 shadow-[0_16px_50px_-40px_rgba(24,33,28,0.4)] transition hover:-translate-y-0.5 hover:border-[#a9c2ad] hover:shadow-[0_20px_55px_-40px_rgba(24,33,28,0.45)] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#23644d]"
                  href={`/decks/${deck.id}`}
                >
                  <div className="flex items-start justify-between gap-4">
                    <div>
                      <p className="text-xs font-semibold uppercase tracking-[0.14em] text-[#78837b]">
                        Mazo
                      </p>
                      <h2 className="mt-3 text-xl font-semibold tracking-tight">
                        {deck.name}
                      </h2>
                    </div>
                    <span className="rounded-full bg-[#edf4ee] px-3 py-1 text-xs font-semibold text-[#23644d]">
                      Estudiar →
                    </span>
                  </div>
                  <p className="mt-5 text-sm leading-6 text-[#65716a]">
                    Repasá vocabulario técnico con cartas y repetición
                    espaciada.
                  </p>
                </Link>
              </li>
            ))}
          </ul>
        )}
      </div>
    </main>
  );
}

function DecksPageFallback() {
  return <main className="min-h-screen" aria-busy="true" />;
}
