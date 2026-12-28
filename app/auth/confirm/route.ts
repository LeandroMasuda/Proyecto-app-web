import { NextResponse, type NextRequest } from "next/server";
import { createClient } from "@/lib/supabase/server";

export async function GET(request: NextRequest) {
  const code = request.nextUrl.searchParams.get("code");

  if (!code) {
    return NextResponse.redirect(
      new URL(
        "/login?error=El%20enlace%20de%20confirmación%20no%20es%20válido.",
        request.url,
      ),
    );
  }

  const supabase = await createClient();
  const { error } = await supabase.auth.exchangeCodeForSession(code);

  if (error) {
    return NextResponse.redirect(
      new URL(
        "/login?error=El%20enlace%20venció%20o%20ya%20fue%20utilizado.%20Solicitá%20uno%20nuevo.",
        request.url,
      ),
    );
  }

  return NextResponse.redirect(new URL("/decks", request.url));
}
