"use server";

import { redirect } from "next/navigation";
import { cleanSituation } from "@/lib/situations";
import { cleanTone } from "@/lib/tones";
import { consumeSituationSearch } from "@/lib/usage";

/** Record a situation search, then open the matching quotes. */
export async function submitSituationSearch(formData: FormData) {
  const situation = cleanSituation(String(formData.get("situation") ?? ""));
  const tone = cleanTone(String(formData.get("tone") ?? ""));
  if (!situation) redirect("/situations");

  const access = await consumeSituationSearch(situation);
  const params = new URLSearchParams({ q: situation });
  if (tone) params.set("tone", tone);
  if (!access.allowed) params.set("limited", "1");
  redirect(`/situations?${params.toString()}`);
}
