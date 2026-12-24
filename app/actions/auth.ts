"use server";

import { revalidatePath } from "next/cache";
import { headers } from "next/headers";
import { redirect } from "next/navigation";
import { createSupabaseServerClient } from "@/lib/supabase/server";
import { isSupabaseConfigured } from "@/lib/supabase/env";

export type AuthState = {
  error?: string;
  message?: string;
};

function readField(formData: FormData, name: string): string {
  const value = formData.get(name);
  return typeof value === "string" ? value.trim() : "";
}

async function siteOrigin(): Promise<string> {
  const headerStore = await headers();
  const host = headerStore.get("x-forwarded-host") ?? headerStore.get("host");
  const proto = headerStore.get("x-forwarded-proto") ?? "http";
  return `${proto}://${host}`;
}

function missingSetup(): AuthState {
  return {
    error:
      "Accounts are not connected yet. Search and the daily quiz still work as a guest.",
  };
}

/** Create an account with email and password. */
export async function signUpWithPassword(
  _previous: AuthState,
  formData: FormData,
): Promise<AuthState> {
  if (!isSupabaseConfigured()) return missingSetup();

  const email = readField(formData, "email");
  const password = readField(formData, "password");
  const username = readField(formData, "username");

  if (!email || !password) {
    return { error: "Enter an email and a password." };
  }
  if (password.length < 8) {
    return { error: "Use a password with at least 8 characters." };
  }

  const supabase = await createSupabaseServerClient();
  if (!supabase) return missingSetup();

  const origin = await siteOrigin();
  const { data, error } = await supabase.auth.signUp({
    email,
    password,
    options: {
      data: username ? { username } : undefined,
      emailRedirectTo: `${origin}/auth/callback`,
    },
  });

  if (error) return { error: error.message };
  if (!data.session) {
    return { message: "Check your email to confirm the account, then log in." };
  }

  revalidatePath("/", "layout");
  redirect("/profile");
}

/** Log in with email and password. */
export async function signInWithPassword(
  _previous: AuthState,
  formData: FormData,
): Promise<AuthState> {
  if (!isSupabaseConfigured()) return missingSetup();

  const email = readField(formData, "email");
  const password = readField(formData, "password");
  if (!email || !password) {
    return { error: "Enter an email and a password." };
  }

  const supabase = await createSupabaseServerClient();
  if (!supabase) return missingSetup();

  const { error } = await supabase.auth.signInWithPassword({ email, password });
  if (error) return { error: error.message };

  revalidatePath("/", "layout");
  redirect("/profile");
}

/** Send a magic link. The account is created if the email is new. */
export async function sendMagicLink(
  _previous: AuthState,
  formData: FormData,
): Promise<AuthState> {
  if (!isSupabaseConfigured()) return missingSetup();

  const email = readField(formData, "email");
  if (!email) return { error: "Enter an email address." };

  const supabase = await createSupabaseServerClient();
  if (!supabase) return missingSetup();

  const origin = await siteOrigin();
  const { error } = await supabase.auth.signInWithOtp({
    email,
    options: {
      emailRedirectTo: `${origin}/auth/callback`,
      shouldCreateUser: true,
    },
  });

  if (error) return { error: error.message };
  return { message: "Check your email for a login link." };
}

/** End the current session. */
export async function signOut() {
  const supabase = await createSupabaseServerClient();
  if (supabase) {
    await supabase.auth.signOut();
  }
  revalidatePath("/", "layout");
  redirect("/");
}
