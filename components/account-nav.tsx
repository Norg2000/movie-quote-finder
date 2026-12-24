import Link from "next/link";
import { signOut } from "@/app/actions/auth";
import { getCurrentUser } from "@/lib/auth";
import { isSupabaseConfigured } from "@/lib/supabase/env";

/** Account links for the header. Guests see a login link. */
export async function AccountNav() {
  const user = await getCurrentUser();

  if (!user) {
    return (
      <Link
        href="/login"
        className="rounded-full border border-border bg-background/70 px-3.5 py-1.5 text-muted transition-colors hover:border-accent hover:text-foreground"
      >
        {isSupabaseConfigured() ? "Log in" : "Account"}
      </Link>
    );
  }

  return (
    <>
      <Link
        href="/collections"
        className="rounded-full border border-border bg-background/70 px-3.5 py-1.5 text-muted transition-colors hover:border-accent hover:text-foreground"
      >
        Collections
      </Link>
      <Link
        href="/profile"
        className="rounded-full border border-border bg-background/70 px-3.5 py-1.5 text-muted transition-colors hover:border-accent hover:text-foreground"
      >
        Profile
      </Link>
      <form action={signOut}>
        <button
          type="submit"
          className="rounded-full border border-border bg-background/70 px-3.5 py-1.5 text-muted transition-colors hover:border-accent hover:text-foreground"
        >
          Log out
        </button>
      </form>
    </>
  );
}
