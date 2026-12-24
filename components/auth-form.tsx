"use client";

import { useActionState, useState } from "react";
import {
  sendMagicLink,
  signInWithPassword,
  signUpWithPassword,
  type AuthState,
} from "@/app/actions/auth";

type AuthFormProps = {
  mode: "login" | "signup";
  configured: boolean;
};

const initialState: AuthState = {};

/** Email/password form plus an optional magic-link form. */
export function AuthForm({ mode, configured }: AuthFormProps) {
  const passwordAction = mode === "signup" ? signUpWithPassword : signInWithPassword;
  const [passwordState, passwordFormAction, passwordPending] = useActionState(
    passwordAction,
    initialState,
  );
  const [magicState, magicFormAction, magicPending] = useActionState(
    sendMagicLink,
    initialState,
  );
  const [method, setMethod] = useState<"password" | "magic">("password");

  if (!configured) {
    return (
      <p className="surface p-5 text-muted">
        Accounts are not connected on this site yet. You can still search quotes
        and take the daily quiz as a guest.
      </p>
    );
  }

  return (
    <div className="flex flex-col gap-5">
      <div className="flex flex-wrap gap-2">
        <button
          type="button"
          onClick={() => setMethod("password")}
          className={`rounded-full border px-3.5 py-1.5 text-sm ${
            method === "password"
              ? "border-accent bg-accent-soft text-foreground"
              : "border-border text-muted"
          }`}
        >
          Email and password
        </button>
        <button
          type="button"
          onClick={() => setMethod("magic")}
          className={`rounded-full border px-3.5 py-1.5 text-sm ${
            method === "magic"
              ? "border-accent bg-accent-soft text-foreground"
              : "border-border text-muted"
          }`}
        >
          Magic link
        </button>
      </div>

      {method === "password" ? (
        <form action={passwordFormAction} className="surface flex flex-col gap-4 p-5">
          {mode === "signup" ? (
            <label className="flex flex-col gap-2 text-sm">
              Username
              <input
                name="username"
                autoComplete="username"
                className="min-h-12 rounded-2xl border border-border bg-background px-4"
              />
            </label>
          ) : null}
          <label className="flex flex-col gap-2 text-sm">
            Email
            <input
              name="email"
              type="email"
              required
              autoComplete="email"
              className="min-h-12 rounded-2xl border border-border bg-background px-4"
            />
          </label>
          <label className="flex flex-col gap-2 text-sm">
            Password
            <input
              name="password"
              type="password"
              required
              minLength={mode === "signup" ? 8 : undefined}
              autoComplete={mode === "signup" ? "new-password" : "current-password"}
              className="min-h-12 rounded-2xl border border-border bg-background px-4"
            />
          </label>
          <button
            type="submit"
            disabled={passwordPending}
            className="min-h-12 rounded-2xl bg-accent px-5 font-medium text-accent-foreground"
          >
            {passwordPending
              ? "Please wait…"
              : mode === "signup"
                ? "Create account"
                : "Log in"}
          </button>
          <AuthNotice state={passwordState} />
        </form>
      ) : (
        <form action={magicFormAction} className="surface flex flex-col gap-4 p-5">
          <label className="flex flex-col gap-2 text-sm">
            Email
            <input
              name="email"
              type="email"
              required
              autoComplete="email"
              className="min-h-12 rounded-2xl border border-border bg-background px-4"
            />
          </label>
          <button
            type="submit"
            disabled={magicPending}
            className="min-h-12 rounded-2xl bg-accent px-5 font-medium text-accent-foreground"
          >
            {magicPending ? "Sending…" : "Email me a login link"}
          </button>
          <AuthNotice state={magicState} />
        </form>
      )}
    </div>
  );
}

function AuthNotice({ state }: { state: AuthState }) {
  if (state.error) {
    return <p className="text-sm text-danger">{state.error}</p>;
  }
  if (state.message) {
    return <p className="text-sm text-success">{state.message}</p>;
  }
  return null;
}
