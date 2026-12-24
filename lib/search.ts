import type { Quote } from "@/lib/types";

/**
 * Quote search.
 *
 * Matching happens in two passes:
 * 1. Exact / substring match on the quote, movie, character, actor, genre, or decade
 * 2. Fuzzy match so common typos still find a line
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
 * Damerau-Levenshtein distance.
 * Adjacent swapped letters, such as "grrot" for "groot", count as one edit.
 */
function damerauLevenshtein(a: string, b: string): number {
  const rows = a.length + 1;
  const cols = b.length + 1;
  const distance = Array.from({ length: rows }, () => Array<number>(cols).fill(0));

  for (let i = 0; i < rows; i += 1) distance[i][0] = i;
  for (let j = 0; j < cols; j += 1) distance[0][j] = j;

  for (let i = 1; i < rows; i += 1) {
    for (let j = 1; j < cols; j += 1) {
      const substitutionCost = a[i - 1] === b[j - 1] ? 0 : 1;
      distance[i][j] = Math.min(
        distance[i - 1][j] + 1,
        distance[i][j - 1] + 1,
        distance[i - 1][j - 1] + substitutionCost,
      );

      const swapped =
        i > 1 &&
        j > 1 &&
        a[i - 1] === b[j - 2] &&
        a[i - 2] === b[j - 1];
      if (swapped) {
        distance[i][j] = Math.min(distance[i][j], distance[i - 2][j - 2] + 1);
      }
    }
  }

  return distance[a.length][b.length];
}

/** True when two words are the same or close enough to count as a typo. */
function wordsAreClose(queryWord: string, candidateWord: string): boolean {
  if (queryWord === candidateWord) return true;
  if (candidateWord.startsWith(queryWord) || queryWord.startsWith(candidateWord)) {
    return Math.min(queryWord.length, candidateWord.length) >= 3;
  }

  const longest = Math.max(queryWord.length, candidateWord.length);
  if (longest < 3) return false;

  // Short words only match a typo when they start with the same letter.
  // That lets "teh" find "the" without matching every three-letter word.
  if (longest === 3) {
    return (
      queryWord[0] === candidateWord[0] &&
      damerauLevenshtein(queryWord, candidateWord) <= 1
    );
  }

  const allowedEdits = longest >= 7 ? 2 : 1;
  return damerauLevenshtein(queryWord, candidateWord) <= allowedEdits;
}

/** Fields that already supported typo-tolerant search. */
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
 * Genre and decade are searchable, but they stay out of the fuzzy pass.
 * Decade labels such as "1930s" and "1940s" differ by one character, so a
 * typo match would pull in the wrong decade.
 */
function quoteCatalogBlob(quote: Quote): string {
  return normalizeText(
    [quoteSearchBlob(quote), quote.genre, quote.decade].join(" "),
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
  const catalogBlob = quoteCatalogBlob(quote);
  const queryWords = tokenize(query);
  const blobWords = tokenize(blob);
  const catalogWords = tokenize(catalogBlob);

  if (!normalizedQuery || queryWords.length === 0) return 0;

  // Strongest: the full quote text matches.
  if (quoteText === normalizedQuery) return 100;

  // Next: the query appears inside the quote as a phrase.
  if (quoteText.includes(normalizedQuery)) return 86;

  // Movie, character, actor, genre, or decade contains the typed phrase.
  if (catalogBlob.includes(normalizedQuery)) return 74;

  // Every query word appears somewhere in the quote metadata.
  const allWordsPresent = queryWords.every((word) =>
    catalogWords.some((candidate) => candidate === word || candidate.startsWith(word)),
  );
  if (allWordsPresent) return 62;

  // Fuzzy fallback: most query words are close to some word in the quote.
  // Genre and decade stay exact so nearby decade labels do not match.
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
