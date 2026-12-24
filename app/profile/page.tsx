import { Suspense } from "react";
import Link from "next/link";
import { redirect } from "next/navigation";
import { getCurrentUser } from "@/lib/auth";
import {
  completedDifficulties,
  nextRank,
  RANK_RULES,
  type MasteryRow,
  type RankName,
} from "@/lib/progress";
import { createSupabaseServerClient } from "@/lib/supabase/server";
import { isSupabaseConfigured } from "@/lib/supabase/env";
import { DIFFICULTY_LABELS, DIFFICULTY_ORDER } from "@/lib/types";

export const metadata = {
  title: "Profile",
};

/** Signed-in dashboard with streak, rank, and difficulty mastery. */
export default function ProfilePage() {
  return (
    <Suspense fallback={<p className="text-muted">Loading your profile…</p>}>
      <ProfileDashboard />
    </Suspense>
  );
}

async function ProfileDashboard() {
  if (!isSupabaseConfigured()) {
    return (
      <SetupNotice message="Profiles need an account connection. Search and the daily quiz still work as a guest." />
    );
  }

  const user = await getCurrentUser();
  if (!user) redirect("/login");

  const supabase = await createSupabaseServerClient();
  if (!supabase) {
    return <SetupNotice message="Could not load the account connection." />;
  }

  const { data: profile } = await supabase
    .from("profiles")
    .select("streak_count, rank, subscription_status")
    .eq("id", user.id)
    .maybeSingle();

  const { data: mastery } = await supabase
    .from("user_difficulty_mastery")
    .select("difficulty, times_completed, times_correct")
    .eq("user_id", user.id);

  const rows: MasteryRow[] = (mastery ?? []).map((row) => ({
    difficulty: row.difficulty,
    timesCompleted: row.times_completed,
    timesCorrect: row.times_correct,
  }));
  const finished = completedDifficulties(rows);
  const rank = (profile?.rank ?? "Curious") as RankName;
  const upcoming = nextRank(rank);

  return (
    <div className="flex flex-col gap-6">
      <div>
        <p className="text-sm font-medium uppercase tracking-[0.18em] text-muted">
          Your progress
        </p>
        <h1 className="mt-2 text-3xl font-semibold tracking-tight sm:text-4xl">
          Profile
        </h1>
        <p className="mt-3 text-muted">{user.email}</p>
      </div>

      <section className="grid gap-4 sm:grid-cols-2">
        <div className="surface p-5">
          <p className="text-sm text-muted">Daily streak</p>
          <p className="mt-2 text-3xl font-semibold">{profile?.streak_count ?? 0}</p>
          <p className="mt-2 text-sm text-muted">
            Finish today&apos;s quiz to keep the streak going.
          </p>
        </div>
        <div className="surface p-5">
          <p className="text-sm text-muted">Rank</p>
          <p className="mt-2 text-3xl font-semibold">{rank}</p>
          <p className="mt-2 text-sm text-muted">
            {upcoming ? `Next rank: ${upcoming}` : "You reached the top rank."}
          </p>
        </div>
      </section>

      <section className="surface p-5">
        <h2 className="text-xl font-semibold">Difficulty mastery</h2>
        <ul className="mt-4 grid gap-3">
          {DIFFICULTY_ORDER.map((difficulty) => {
            const row = rows.find((item) => item.difficulty === difficulty);
            const done = finished.includes(difficulty);
            return (
              <li
                key={difficulty}
                className="flex flex-wrap items-center justify-between gap-2 rounded-2xl border border-border px-4 py-3"
              >
                <span>{DIFFICULTY_LABELS[difficulty]}</span>
                <span className="text-sm text-muted">
                  {done
                    ? `Completed ${row?.timesCompleted ?? 0} · ${row?.timesCorrect ?? 0} correct`
                    : "Not completed yet"}
                </span>
              </li>
            );
          })}
        </ul>
      </section>

      <section className="surface p-5">
        <h2 className="text-xl font-semibold">How ranks work</h2>
        <ul className="mt-4 grid gap-3 text-sm leading-6 text-muted">
          {RANK_RULES.map((rule) => (
            <li key={rule.rank}>
              <span className="font-medium text-foreground">{rule.rank}.</span>{" "}
              {rule.detail}
            </li>
          ))}
        </ul>
      </section>

      <section className="surface p-5">
        <h2 className="text-xl font-semibold">Plan</h2>
        <p className="mt-2 text-muted">
          {profile?.subscription_status === "paid"
            ? "Paid plan: unlimited situation searches."
            : "Free plan: situation searches are limited each day."}
        </p>
        <Link href="/pricing" className="mt-3 inline-block text-sm underline underline-offset-4">
          See plans
        </Link>
      </section>

      <Link
        href="/collections"
        className="inline-flex min-h-12 items-center justify-center rounded-2xl border border-border px-5 font-medium"
      >
        Open collections
      </Link>
    </div>
  );
}

function SetupNotice({ message }: { message: string }) {
  return <p className="surface p-5 text-muted">{message}</p>;
}
