"use server";

import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";

type Credentials = {
  email: string;
  password: string;
};

function readCredentials(formData: FormData): Credentials | null {
  const email = formData.get("email");
  const password = formData.get("password");

  if (
    typeof email !== "string" ||
    typeof password !== "string" ||
    !email.trim() ||
    password.length < 6
  ) {
    return null;
  }

  return { email: email.trim(), password };
}

export async function signIn(formData: FormData) {
  const credentials = readCredentials(formData);

  if (!credentials) {
    redirect("/login?error=Ingresá%20un%20email%20y%20una%20contraseña%20válidos.");
  }

  const supabase = await createClient();
  const { error } = await supabase.auth.signInWithPassword(credentials);

  if (error) {
    redirect(`/login?error=${encodeURIComponent(error.message)}`);
  }

  redirect("/decks");
}

export async function signUp(formData: FormData) {
  const credentials = readCredentials(formData);

  if (!credentials) {
    redirect(
      "/signup?error=Ingresá%20un%20email%20y%20una%20contraseña%20de%20al%20menos%206%20caracteres.",
    );
  }

  const siteUrl = process.env.NEXT_PUBLIC_SITE_URL || "http://localhost:3000";
  const emailRedirectTo = new URL("/auth/confirm", siteUrl).toString();
  const supabase = await createClient();
  const { data, error } = await supabase.auth.signUp({
    ...credentials,
    options: { emailRedirectTo },
  });

  if (error) {
    redirect(`/signup?error=${encodeURIComponent(error.message)}`);
  }

  if (data.session) {
    redirect("/decks");
  }

  redirect("/signup?message=Revisá%20tu%20email%20para%20confirmar%20la%20cuenta.");
}

export async function signOut() {
  const supabase = await createClient();
  const { error } = await supabase.auth.signOut();

  if (error) {
    throw new Error(`No se pudo cerrar la sesión: ${error.message}`);
  }

  redirect("/login?message=Se%20cerró%20la%20sesión.");
}
