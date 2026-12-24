import { normalizeText } from "@/lib/search";
import { quoteHasTone, type ToneFilter } from "@/lib/tones";
import type { Quote } from "@/lib/types";

const MAX_SITUATION_LENGTH = 280;
const RESULT_LIMIT = 8;

const STOP_WORDS = new Set([
  "a", "an", "the", "i", "im", "my", "me", "to", "and", "or", "of", "in",
  "on", "for", "with", "is", "am", "are", "be", "this", "that", "it", "at",
  "we", "you", "our", "about", "just", "really", "very", "today", "want",
  "need", "have", "has", "was", "were", "been", "from", "big", "good",
  "bad", "little", "thing", "things", "people", "day", "time", "new", "old",
  "being", "about",
]);

const GENERIC_WORDS = new Set(["work", "job", "office", "meeting", "friend", "love", "money"]);

type SituationCue = {
  cues: string[];
  tones: ToneFilter[];
  keywords: string[];
};

/** Everyday situations mapped to tones and words that often fit them. */
const SITUATION_CUES: SituationCue[] = [
  {
    cues: ["nervous", "anxious", "speech", "interview", "scared", "afraid", "stage fright"],
    tones: ["inspirational", "wholesome"],
    keywords: ["afraid", "fear", "brave", "courage", "ready", "believe", "scared", "nervous"],
  },
  {
    cues: ["boss", "work", "job", "office", "coworker", "meeting", "fired"],
    tones: ["sarcastic", "funny", "dramatic"],
    keywords: ["boss", "job", "work", "office", "fired", "quit"],
  },
  {
    cues: ["breakup", "break up", "love", "crush", "date", "heart"],
    tones: ["romantic", "dramatic"],
    keywords: ["love", "heart", "kiss", "forever", "leave", "sorry"],
  },
  {
    cues: ["angry", "mad", "unfair", "revenge", "argue", "fight"],
    tones: ["threatening", "dramatic", "sarcastic"],
    keywords: ["angry", "fight", "unfair", "boss", "sorry"],
  },
  {
    cues: ["friend", "lonely", "alone", "support", "kind"],
    tones: ["wholesome", "inspirational"],
    keywords: ["friend", "together", "help", "alone", "kind"],
  },
  {
    cues: ["late", "mistake", "awkward", "embarrassed", "sorry", "oops"],
    tones: ["funny", "sarcastic"],
    keywords: ["sorry", "wrong", "oops", "mistake", "awkward"],
  },
  {
    cues: ["win", "success", "proud", "celebrate", "passed"],
    tones: ["inspirational", "funny"],
    keywords: ["win", "best", "proud", "did", "great"],
  },
  {
    cues: ["money", "broke", "rent", "bill", "expensive"],
    tones: ["funny", "dramatic", "sarcastic"],
    keywords: ["money", "pay", "broke", "rich", "dollar"],
  },
];

export type SituationMatch = {
  quote: Quote;
  whyFits: string;
  score: number;
};

/** Trim and cap a situation description. */
export function cleanSituation(raw: string | string[] | undefined): string {
  const value = Array.isArray(raw) ? raw[0] : raw;
  return (value ?? "").trim().slice(0, MAX_SITUATION_LENGTH);
}

function situationWords(situation: string): string[] {
  return normalizeText(situation)
    .split(" ")
    .filter((word) => word.length > 2 && !STOP_WORDS.has(word));
}

function matchedCues(situation: string): SituationCue[] {
  const normalized = normalizeText(situation);
  return SITUATION_CUES.filter((cue) =>
    cue.cues.some((item) => normalized.includes(normalizeText(item))),
  );
}

function explainMatch(
  quote: Quote,
  keywords: string[],
  tones: ToneFilter[],
): string {
  const parts: string[] = [];
  if (keywords.length > 0) {
    parts.push(`it touches on ${keywords.slice(0, 3).join(", ")}`);
  }
  if (tones.length > 0) {
    parts.push(`the tone is ${tones[0]}`);
  }
  if (parts.length === 0) {
    return `This short line fits the situation you described, and it stays attributed to ${quote.character} in ${quote.movieTitle}.`;
  }
  return `This fits because ${parts.join(" and ")}.`;
}

/**
 * Find short quotes that fit a real-life situation.
 * Matching uses the description, related tones, and an optional tone filter.
 */
export function findQuotesForSituation(
  rawSituation: string,
  quotes: Quote[],
  tone: ToneFilter | null,
): SituationMatch[] {
  const situation = cleanSituation(rawSituation);
  if (!situation) return [];

  const normalizedSituation = normalizeText(situation);
  const words = situationWords(situation);
  const cues = matchedCues(situation);
  const cueKeywords = [...new Set(cues.flatMap((cue) => cue.keywords))];
  const cueTones = [...new Set(cues.flatMap((cue) => cue.tones))];

  const matches: SituationMatch[] = [];

  for (const quote of quotes) {
    if (tone && !quoteHasTone(quote, tone)) continue;

    const blob = normalizeText(
      `${quote.quoteText} ${quote.movieTitle} ${quote.character} ${quote.toneTags.join(" ")}`,
    );
    const quoteWords = new Set(blob.split(" "));

    const wordHits = words.filter((word) => quoteWords.has(word));
    const keywordHits = cueKeywords.filter((word) => quoteWords.has(word));
    const toneHits = cueTones.filter((item) => quoteHasTone(quote, item));

    const situationScore = wordHits.length * 8 + keywordHits.length * 5 + toneHits.length * 3;
    // A tone chip only narrows results. It should not pull in unrelated quotes.
    if (situationScore <= 0) continue;
    const specificHits = wordHits.filter((word) => !GENERIC_WORDS.has(word));
    const situationKeywords = cueKeywords.filter(
      (word) =>
        !GENERIC_WORDS.has(word) &&
        (words.includes(word) || normalizedSituation.includes(word)),
    );
    const specificKeywordHits = keywordHits.filter((word) => situationKeywords.includes(word));
    // Broad words such as "work" can support a match, but they cannot be the only reason.
    if (specificHits.length === 0 && specificKeywordHits.length === 0) continue;

    let score = situationScore;
    if (tone && quoteHasTone(quote, tone)) score += 4;

    matches.push({
      quote,
      score,
      whyFits: explainMatch(
        quote,
        [...new Set([...specificHits, ...specificKeywordHits, ...wordHits])],
        tone ? [tone, ...toneHits] : toneHits,
      ),
    });
  }

  return matches
    .sort((left, right) => {
      if (right.score !== left.score) return right.score - left.score;
      return left.quote.movieTitle.localeCompare(right.quote.movieTitle);
    })
    .slice(0, RESULT_LIMIT);
}
