import type { Quote } from "@/lib/types";

/** Tone filters shown in the UI. */
export const TONE_FILTERS = [
  "funny",
  "sarcastic",
  "inspirational",
  "romantic",
  "threatening",
  "wholesome",
  "dramatic",
  "witty",
] as const;

export type ToneFilter = (typeof TONE_FILTERS)[number];

/** Stored quote tags that count as each filter. */
const TONE_ALIASES: Record<ToneFilter, string[]> = {
  funny: ["funny", "comic"],
  sarcastic: ["sarcastic", "dry", "witty", "sharp"],
  inspirational: ["inspirational", "hopeful", "brave", "triumphant"],
  romantic: ["romantic"],
  threatening: ["threatening", "aggressive", "angry"],
  wholesome: ["wholesome", "hopeful"],
  dramatic: ["dramatic", "tense", "emotional", "desperate"],
  witty: ["witty", "dry", "sharp"],
};

/** Read a tone filter from the URL. Unknown values are ignored. */
export function cleanTone(rawTone: string | string[] | undefined): ToneFilter | null {
  const value = Array.isArray(rawTone) ? rawTone[0] : rawTone;
  if (!value) return null;
  return TONE_FILTERS.includes(value as ToneFilter) ? (value as ToneFilter) : null;
}

/** True when a quote carries the requested tone or a close stored tag. */
export function quoteHasTone(quote: Quote, tone: ToneFilter): boolean {
  const aliases = TONE_ALIASES[tone];
  return quote.toneTags.some((tag) => aliases.includes(tag));
}

/** Keep quotes that match an optional tone filter. */
export function filterQuotesByTone(quotes: Quote[], tone: ToneFilter | null): Quote[] {
  if (!tone) return quotes;
  return quotes.filter((quote) => quoteHasTone(quote, tone));
}
