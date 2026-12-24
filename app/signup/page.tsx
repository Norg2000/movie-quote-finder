import Link from "next/link";
import { AuthForm } from "@/components/auth-form";
import { isSupabaseConfigured } from "@/lib/supabase/env";

export const metadata = {
  title: "Sign up",
};

/** Optional signup with email and password or a magic link. */
export default function SignupPage() {
  return (
    <div className="flex flex-col gap-6">
      <div>
        <h1 className="text-3xl font-semibold tracking-tight sm:text-4xl">
          Create an account
        </h1>
        <p className="mt-3 text-muted">
          Save collections and keep a quiz streak. You can still browse without
          signing up.
        </p>
      </div>
      <AuthForm mode="signup" configured={isSupabaseConfigured()} />
      <p className="text-sm text-muted">
        Already have an account?{" "}
        <Link href="/login" className="underline underline-offset-4">
          Log in
        </Link>
      </p>
    </div>
  );
}
