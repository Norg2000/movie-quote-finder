import Link from "next/link";
import { AuthForm } from "@/components/auth-form";
import { isSupabaseConfigured } from "@/lib/supabase/env";

export const metadata = {
  title: "Log in",
};

/** Optional login. Guests can keep using search and the quiz. */
export default function LoginPage() {
  return (
    <div className="flex flex-col gap-6">
      <div>
        <h1 className="text-3xl font-semibold tracking-tight sm:text-4xl">Log in</h1>
        <p className="mt-3 text-muted">
          Accounts are optional. Search and the daily quiz stay open to guests.
        </p>
      </div>
      <AuthForm mode="login" configured={isSupabaseConfigured()} />
      <p className="text-sm text-muted">
        Need an account?{" "}
        <Link href="/signup" className="underline underline-offset-4">
          Sign up
        </Link>
      </p>
    </div>
  );
}
