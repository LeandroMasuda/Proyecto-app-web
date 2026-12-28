import Link from "next/link";

export default function Home() {
  return (
    <main className="min-h-screen overflow-hidden px-5 py-8 sm:px-8 sm:py-10">
      <div className="mx-auto max-w-6xl">
        <header className="flex items-center justify-between">
          <Link className="text-sm font-bold tracking-wide text-[#23644d]" href="/">
            INGLÉS TÉCNICO
          </Link>
          <div className="flex items-center gap-3">
            <Link
              className="rounded-lg px-3 py-2 text-sm font-medium text-[#536159] transition hover:text-[#18211c]"
              href="/login"
            >
              Iniciar sesión
            </Link>
            <Link
              className="rounded-xl bg-[#23644d] px-4 py-2.5 text-sm font-semibold text-white transition hover:bg-[#194d3a]"
              href="/signup"
            >
              Crear cuenta
            </Link>
          </div>
        </header>

        <section className="grid items-center gap-14 py-20 sm:py-28 lg:grid-cols-[1.05fr_0.95fr]">
          <div>
            <p className="inline-flex rounded-full border border-[#d4dfd6] bg-white/70 px-4 py-2 text-xs font-semibold uppercase tracking-[0.14em] text-[#23644d]">
              Inglés para informática
            </p>
            <h1 className="mt-7 max-w-2xl text-5xl font-semibold leading-[1.08] tracking-[-0.045em] sm:text-6xl">
              El idioma de la tecnología,{" "}
              <span className="text-[#23644d]">a tu ritmo.</span>
            </h1>
            <p className="mt-6 max-w-xl text-lg leading-8 text-[#65716a]">
              Aprendé vocabulario técnico con mazos temáticos y repetición
              espaciada. Entendé los términos y cómo se usan en contexto.
            </p>
            <div className="mt-9 flex flex-wrap gap-3">
              <Link
                className="rounded-xl bg-[#23644d] px-5 py-3.5 font-semibold text-white transition hover:bg-[#194d3a]"
                href="/signup"
              >
                Empezar a aprender
              </Link>
              <Link
                className="rounded-xl border border-[#cfd9d1] bg-white/70 px-5 py-3.5 font-semibold text-[#34443a] transition hover:bg-white"
                href="/login"
              >
                Ya tengo una cuenta
              </Link>
            </div>
          </div>

          <div
            aria-label="Vista previa de una carta de vocabulario"
            className="relative mx-auto w-full max-w-md"
          >
            <div className="absolute -inset-4 rotate-[-5deg] rounded-[2rem] bg-[#dce9dd]" />
            <div className="relative rounded-[2rem] border border-[#dfe4dc] bg-white p-7 shadow-[0_30px_90px_-45px_rgba(24,33,28,0.4)] sm:p-9">
              <div className="flex items-center justify-between">
                <span className="rounded-full bg-[#edf4ee] px-3 py-1.5 text-xs font-semibold text-[#23644d]">
                  Git y control de versiones
                </span>
                <span className="text-xs font-medium text-[#89938c]">01 / 10</span>
              </div>
              <div className="py-14 text-center">
                <p className="text-xs font-semibold uppercase tracking-[0.18em] text-[#89938c]">
                  Término en inglés
                </p>
                <p className="mt-4 text-4xl font-semibold tracking-tight">
                  commit
                </p>
                <p className="mt-3 text-sm text-[#65716a]">
                  Un concepto esencial, en contexto.
                </p>
              </div>
              <div className="h-px bg-[#edf0eb]" />
              <div className="flex items-center justify-between pt-5 text-sm">
                <span className="text-[#65716a]">Repetición espaciada</span>
                <span className="font-semibold text-[#23644d]">A tu ritmo</span>
              </div>
            </div>
          </div>
        </section>
      </div>
    </main>
  );
}
