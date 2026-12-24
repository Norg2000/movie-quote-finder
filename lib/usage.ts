import "server-only";

import { cookies } from "next/headers";
import { getCurrentUser } from "@/lib/auth";
import { getTodayUtc } from "@/lib/dates";
import { createSupabaseServerClient } from "@/lib/supabase/server";

/** Free plan situation searches allowed each UTC day. */
export const FREE_SITUATION_SEARCHES_PER_DAY = 5;

const COOKIE_NAME = "mqf_situation_usage";

export type SituationAccess = {
  allowed: boolean;
  paid: boolean;
  remaining: number | null;
  limit: number;
};

type UsageCookie = {
  day: string;
  queries: string[];
};

function readCookie(raw: string | undefined, today: string): UsageCookie {
  if (!raw) return { day: today, queries: [] };
  const [day, packed] = raw.split("|");
  if (day !== today) return { day: today, queries: [] };
  return { day, queries: packed ? packed.split(",").filter(Boolean) : [] };
}

function queryKey(situation: string): string {
  return normalizeKey(situation).slice(0, 48);
}

function normalizeKey(situation: string): string {
  return situation.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");
}

async function paidUser(): Promise<boolean> {
  const user = await getCurrentUser();
  if (!user) return false;
  const supabase = await createSupabaseServerClient();
  if (!supabase) return false;
  const { data } = await supabase
    .from("profiles")
    .select("subscription_status")
    .eq("id", user.id)
    .maybeSingle();
  return data?.subscription_status === "paid";
}

/**
 * Check and record a situation search.
 * Repeating the same description on the same day does not use another search.
 */
export async function consumeSituationSearch(situation: string): Promise<SituationAccess> {
  const today = await getTodayUtc();
  const paid = await paidUser();
  if (paid) {
    return {
      allowed: true,
      paid: true,
      remaining: null,
      limit: FREE_SITUATION_SEARCHES_PER_DAY,
    };
  }

  const cookieStore = await cookies();
  const usage = readCookie(cookieStore.get(COOKIE_NAME)?.value, today);
  const key = queryKey(situation);

  if (key && usage.queries.includes(key)) {
    return {
      allowed: true,
      paid: false,
      remaining: Math.max(0, FREE_SITUATION_SEARCHES_PER_DAY - usage.queries.length),
      limit: FREE_SITUATION_SEARCHES_PER_DAY,
    };
  }

  if (usage.queries.length >= FREE_SITUATION_SEARCHES_PER_DAY) {
    return {
      allowed: false,
      paid: false,
      remaining: 0,
      limit: FREE_SITUATION_SEARCHES_PER_DAY,
    };
  }

  if (key) usage.queries.push(key);
  cookieStore.set(COOKIE_NAME, `${today}|${usage.queries.join(",")}`, {
    httpOnly: true,
    sameSite: "lax",
    path: "/",
    maxAge: 60 * 60 * 36,
  });

  return {
    allowed: true,
    paid: false,
    remaining: Math.max(0, FREE_SITUATION_SEARCHES_PER_DAY - usage.queries.length),
    limit: FREE_SITUATION_SEARCHES_PER_DAY,
  };
}

/** Remaining free searches without recording a new one. */
export async function peekSituationAccess(): Promise<SituationAccess> {
  const today = await getTodayUtc();
  const paid = await paidUser();
  if (paid) {
    return {
      allowed: true,
      paid: true,
      remaining: null,
      limit: FREE_SITUATION_SEARCHES_PER_DAY,
    };
  }

  const cookieStore = await cookies();
  const usage = readCookie(cookieStore.get(COOKIE_NAME)?.value, today);
  return {
    allowed: usage.queries.length < FREE_SITUATION_SEARCHES_PER_DAY,
    paid: false,
    remaining: Math.max(0, FREE_SITUATION_SEARCHES_PER_DAY - usage.queries.length),
    limit: FREE_SITUATION_SEARCHES_PER_DAY,
  };
}

/** True when this situation was already counted today, or the viewer is paid. */
export async function situationResultsUnlocked(situation: string): Promise<boolean> {
  const today = await getTodayUtc();
  if (await paidUser()) return true;

  const cookieStore = await cookies();
  const usage = readCookie(cookieStore.get(COOKIE_NAME)?.value, today);
  const key = queryKey(situation);
  return Boolean(key) && usage.queries.includes(key);
}
