import { createClient, type SupabaseClient } from "@supabase/supabase-js";

/**
 * Optional Supabase client.
 *
 * Phase 1 reads sample quotes from local files, so these helpers return
 * `null` until you add real project keys. Later phases can call
 * `getSupabaseClient()` and swap the data layer without rewriting pages.
 */

export function isSupabaseConfigured(): boolean {
  return Boolean(
    process.env.NEXT_PUBLIC_SUPABASE_URL &&
      process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY,
  );
}

export function getSupabaseClient(): SupabaseClient | null {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const anonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

  if (!url || !anonKey) {
    return null;
  }

  return createClient(url, anonKey);
}
