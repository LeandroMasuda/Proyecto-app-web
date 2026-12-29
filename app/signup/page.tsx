import Link from "next/link";
import { Suspense } from "react";
import { signUp } from "@/app/actions";
import { AuthFeedback } from "@/app/ui/auth-feedback";

type SignupPageProps = {
  searchParams: Promise<{ error?: string; message?: string }>;
};

export default function SignupPage({ searchParams }: SignupPageProps) {
  return (
    <Suspense fallback={<AuthPageFallback />}>
      <SignupContent searchParams={searchParams} />
    </Suspense>
  );
}

async function SignupContent({ searchParams }: SignupPageProps) {
  const { error, message } = await searchParams;

  return (
    <main className="flex min-h-screen flex-col px-5 py-5 sm:px-8 sm:py-7">
      <header className="mx-auto w-full max-w-6xl">
        <Link
          className="inline-flex min-h-12 items-center rounded-xl px-4 text-sm font-medium text-[#536159] transition hover:bg-white hover:text-[#23644d] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#23644d]"
          href="/"
        >
          ← Volver
        </Link>
      </header>
      <div className="flex flex-1 items-center justify-center pb-8 pt-5">
        <section className="w-full max-w-md rounded-3xl border border-[#dfe4dc] bg-white p-8 shadow-[0_24px_80px_-48px_rgba(24,33,28,0.35)] sm:p-10">
          <Link
            className="text-sm font-bold tracking-wide text-[#23644d]"
            href="/"
          >
            INGLÉS TÉCNICO
          </Link>
          <h1 className="mt-8 text-3xl font-semibold tracking-tight">
            Creá tu cuenta
          </h1>
          <p className="mt-2 text-sm leading-6 text-[#65716a]">
            Guardá tu progreso y retomá el estudio cuando quieras.
          </p>

          <div className="mt-6">
            <AuthFeedback error={error} message={message} />
          </div>

          <form action={signUp} className="mt-6 space-y-5">
            <label className="block text-sm font-medium text-[#34443a]">
              Email
              <input
                autoComplete="email"
                className="mt-2 w-full rounded-xl border border-[#d8dfd9] bg-white px-4 py-3 text-[#18211c] outline-none transition focus:border-[#23644d] focus:ring-2 focus:ring-[#23644d]/15"
                name="email"
                required
                type="email"
              />
            </label>
            <label className="block text-sm font-medium text-[#34443a]">
              Contraseña
              <input
                autoComplete="new-password"
                className="mt-2 w-full rounded-xl border border-[#d8dfd9] bg-white px-4 py-3 text-[#18211c] outline-none transition focus:border-[#23644d] focus:ring-2 focus:ring-[#23644d]/15"
                minLength={6}
                name="password"
                required
                type="password"
              />
            </label>
            <button
              className="w-full rounded-xl bg-[#23644d] px-4 py-3 font-semibold text-white transition hover:bg-[#194d3a] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#23644d]"
              type="submit"
            >
              Crear cuenta
            </button>
          </form>

          <p className="mt-6 text-center text-sm text-[#65716a]">
            ¿Ya tenés cuenta?{" "}
            <Link
              className="font-semibold text-[#23644d] hover:underline"
              href="/login"
            >
              Iniciar sesión
            </Link>
          </p>
        </section>
      </div>
    </main>
  );
}

function AuthPageFallback() {
  return <main className="min-h-screen" aria-busy="true" />;
}
