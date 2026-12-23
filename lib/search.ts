import type { Quote } from "@/lib/types";

/**
 * Quote search for Phase 1.
 *
 * Matching happens in two passes:
 * 1. Exact / substring match on the quote, movie, character, or actor
 * 2. Basic fuzzy match so small typos still find a line
 *
 * Results are sorted from strongest match to weakest.
 */

const MAX_QUERY_LENGTH = 120;

/** Lowercase, strip punctuation, and collapse extra spaces. */
export function normalizeText(value: string): string {
  return value
    .toLowerCase()
    .replace(/['’]/g, "")
    .replace(/[^a-z0-9\s]/g, " ")
    .replace(/\s+/g, " ")
    .trim();
}

/** Split a normalized string into words. */
function tokenize(value: string): string[] {
  const normalized = normalizeText(value);
  return normalized ? normalized.split(" ") : [];
}

/**
 * Levenshtein distance: how many single-letter edits turn `a` into `b`.
 * Used only for short words so search stays fast.
 */
function levenshtein(a: string, b: string): number {
  if (a === b) return 0;
  if (!a.length) return b.length;
  if (!b.length) return a.length;

  const previous = Array.from({ length: b.length + 1 }, (_, index) => index);

  for (let i = 0; i < a.length; i += 1) {
    let diagonal = previous[0];
    previous[0] = i + 1;

    for (let j = 0; j < b.length; j += 1) {
      const nextDiagonal = previous[j + 1];
      const substitutionCost = a[i] === b[j] ? 0 : 1;
      previous[j + 1] = Math.min(
        previous[j + 1] + 1,
        previous[j] + 1,
        diagonal + substitutionCost,
      );
      diagonal = nextDiagonal;
    }
  }

  return previous[b.length];
}

/** True when two words are the same or only one or two letters apart. */
function wordsAreClose(queryWord: string, candidateWord: string): boolean {
  if (queryWord === candidateWord) return true;
  if (candidateWord.startsWith(queryWord) || queryWord.startsWith(candidateWord)) {
    return Math.min(queryWord.length, candidateWord.length) >= 3;
  }

  const longest = Math.max(queryWord.length, candidateWord.length);
  if (longest < 4) return false;

  const allowedEdits = longest >= 8 ? 2 : 1;
  return levenshtein(queryWord, candidateWord) <= allowedEdits;
}

/** Build one searchable string from every attributed field. */
function quoteSearchBlob(quote: Quote): string {
  return normalizeText(
    [
      quote.quoteText,
      quote.movieTitle,
      quote.character,
      quote.actor,
      String(quote.year),
    ].join(" "),
  );
}

/**
 * Score one quote against a query.
 * Higher is better. Zero means "no match".
 */
function scoreQuote(query: string, quote: Quote): number {
  const normalizedQuery = normalizeText(query);
  const quoteText = normalizeText(quote.quoteText);
  const blob = quoteSearchBlob(quote);
  const queryWords = tokenize(query);
  const blobWords = tokenize(blob);

  if (!normalizedQuery || queryWords.length === 0) return 0;

  // Strongest: the full quote text matches.
  if (quoteText === normalizedQuery) return 100;

  // Next: the query appears inside the quote as a phrase.
  if (quoteText.includes(normalizedQuery)) return 86;

  // Movie, character, or actor contains the typed phrase.
  if (blob.includes(normalizedQuery)) return 74;

  // Every query word appears somewhere in the quote metadata.
  const allWordsPresent = queryWords.every((word) =>
    blobWords.some((candidate) => candidate === word || candidate.startsWith(word)),
  );
  if (allWordsPresent) return 62;

  // Fuzzy fallback: most query words are close to some word in the quote.
  const closeMatches = queryWords.filter((word) =>
    blobWords.some((candidate) => wordsAreClose(word, candidate)),
  ).length;

  const coverage = closeMatches / queryWords.length;
  if (coverage >= 0.6) {
    return Math.round(30 + coverage * 20);
  }

  return 0;
}

/** Trim and cap the raw query from the URL or form. */
export function cleanQuery(rawQuery: string | string[] | undefined): string {
  const value = Array.isArray(rawQuery) ? rawQuery[0] : rawQuery;
  return (value ?? "").trim().slice(0, MAX_QUERY_LENGTH);
}

/**
 * Search sample quotes.
 * Returns an empty list when the query is blank.
 */
export function searchQuotes(rawQuery: string, quotes: Quote[]): Quote[] {
  const query = cleanQuery(rawQuery);
  if (!query) return [];

  return quotes
    .map((quote) => ({ quote, score: scoreQuote(query, quote) }))
    .filter((entry) => entry.score > 0)
    .sort((left, right) => {
      if (right.score !== left.score) return right.score - left.score;
      return left.quote.movieTitle.localeCompare(right.quote.movieTitle);
    })
    .map((entry) => entry.quote);
}
