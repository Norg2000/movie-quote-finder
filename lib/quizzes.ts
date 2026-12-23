import { SAMPLE_QUOTES, getQuoteById } from "@/lib/quotes";
import type { Difficulty, Quiz, QuizQuestion, Quote } from "@/lib/types";
import { DIFFICULTY_ORDER } from "@/lib/types";

/**
 * Builds a daily quiz from the sample quote list.
 *
 * The same date always produces the same five questions, so the archive
 * can rebuild past quizzes without storing them in a database yet.
 */

/** How many past quizzes the Phase 1 archive shows. */
export const ARCHIVE_DAY_COUNT = 14;

/** Tiny seeded random generator so a date always shuffles the same way. */
function createRng(seed: number): () => number {
  let value = seed >>> 0;
  return () => {
    value += 0x6d2b79f5;
    let mixed = Math.imul(value ^ (value >>> 15), 1 | value);
    mixed ^= mixed + Math.imul(mixed ^ (mixed >>> 7), 61 | mixed);
    return ((mixed ^ (mixed >>> 14)) >>> 0) / 4294967296;
  };
}

/** Turn a date string into a numeric seed. */
function hashString(input: string): number {
  let hash = 2166136261;
  for (let index = 0; index < input.length; index += 1) {
    hash ^= input.charCodeAt(index);
    hash = Math.imul(hash, 16777619);
  }
  return hash >>> 0;
}

/** Shuffle a copy of an array using the seeded generator. */
function shuffle<T>(items: T[], rng: () => number): T[] {
  const copy = [...items];
  for (let index = copy.length - 1; index > 0; index -= 1) {
    const swapWith = Math.floor(rng() * (index + 1));
    [copy[index], copy[swapWith]] = [copy[swapWith], copy[index]];
  }
  return copy;
}

/** Pick `count` unique values that are not the correct answer. */
function pickDistractors(
  pool: string[],
  correct: string,
  count: number,
  rng: () => number,
): string[] {
  const unique = [...new Set(pool.filter((item) => item !== correct))];
  return shuffle(unique, rng).slice(0, count);
}

/** Quotes tagged for a difficulty, falling back to the full list if needed. */
function quotesForDifficulty(difficulty: Difficulty): Quote[] {
  const matching = SAMPLE_QUOTES.filter(
    (quote) => quote.difficultyHint === difficulty,
  );
  return matching.length >= 4 ? matching : SAMPLE_QUOTES;
}

/** Hide one meaningful word for the Genius fill-in-the-blank question. */
function blankQuote(quoteText: string, rng: () => number): {
  prompt: string;
  missingWord: string;
} {
  const words = quoteText.split(/\s+/);
  const candidates = words
    .map((word, index) => ({ word, index }))
    .filter(({ word }) => word.replace(/[^a-zA-Z]/g, "").length >= 4);

  const chosen =
    candidates[Math.floor(rng() * candidates.length)] ??
    ({ word: words[0], index: 0 } as { word: string; index: number });

  const missingWord = chosen.word.replace(/[^a-zA-Z'-]/g, "");
  const promptWords = [...words];
  promptWords[chosen.index] = chosen.word.replace(missingWord, "_____");

  return { prompt: promptWords.join(" "), missingWord };
}

/** Build four answer choices, including the correct one. */
function withOptions(
  correct: string,
  distractors: string[],
  rng: () => number,
): string[] {
  return shuffle([correct, ...distractors], rng);
}

function buildQuestion(
  date: string,
  difficulty: Difficulty,
  quote: Quote,
  rng: () => number,
): QuizQuestion {
  const quizId = `quiz-${date}`;
  const id = `${quizId}-${difficulty}`;

  if (difficulty === "easy") {
    const correctAnswer = quote.movieTitle;
    const options = withOptions(
      correctAnswer,
      pickDistractors(
        SAMPLE_QUOTES.map((item) => item.movieTitle),
        correctAnswer,
        3,
        rng,
      ),
      rng,
    );
    return {
      id,
      quizId,
      difficulty,
      questionText: `Which movie is this line from?\n“${quote.quoteText}”`,
      correctAnswer,
      options,
      quoteId: quote.id,
    };
  }

  if (difficulty === "medium") {
    const correctAnswer = quote.character;
    const options = withOptions(
      correctAnswer,
      pickDistractors(
        SAMPLE_QUOTES.map((item) => item.character),
        correctAnswer,
        3,
        rng,
      ),
      rng,
    );
    return {
      id,
      quizId,
      difficulty,
      questionText: `Who says this line?\n“${quote.quoteText}”`,
      correctAnswer,
      options,
      quoteId: quote.id,
    };
  }

  if (difficulty === "hard") {
    const correctAnswer = String(quote.year);
    const yearPool = SAMPLE_QUOTES.map((item) => String(item.year));
    const options = withOptions(
      correctAnswer,
      pickDistractors(yearPool, correctAnswer, 3, rng),
      rng,
    );
    return {
      id,
      quizId,
      difficulty,
      questionText: `What year was ${quote.movieTitle} released?\nHint: “${quote.quoteText}”`,
      correctAnswer,
      options,
      quoteId: quote.id,
    };
  }

  if (difficulty === "extra_hard") {
    const correctAnswer = quote.actor;
    const options = withOptions(
      correctAnswer,
      pickDistractors(
        SAMPLE_QUOTES.map((item) => item.actor),
        correctAnswer,
        3,
        rng,
      ),
      rng,
    );
    return {
      id,
      quizId,
      difficulty,
      questionText: `Which actor delivered this line as ${quote.character}?\n“${quote.quoteText}”`,
      correctAnswer,
      options,
      quoteId: quote.id,
    };
  }

  const { prompt, missingWord } = blankQuote(quote.quoteText, rng);
  // Lowercase fill-in choices so a word from the start of another quote
  // does not stand out just because it is capitalized.
  const normalizedMissing = missingWord.toLowerCase();
  const wordPool = SAMPLE_QUOTES.flatMap((item) =>
    item.quoteText
      .split(/\s+/)
      .map((word) => word.replace(/[^a-zA-Z'-]/g, "").toLowerCase())
      .filter((word) => word.length >= 4),
  );
  const options = withOptions(
    normalizedMissing,
    pickDistractors(wordPool, normalizedMissing, 3, rng),
    rng,
  );

  return {
    id,
    quizId,
    difficulty,
    questionText: `Complete the quote from ${quote.movieTitle}:\n“${prompt}”`,
    correctAnswer: normalizedMissing,
    options,
    quoteId: quote.id,
  };
}

/** Create the five-level quiz for one UTC date. */
export function getQuizForDate(date: string): Quiz {
  const rng = createRng(hashString(`movie-quote-finder:${date}`));
  const usedQuoteIds = new Set<string>();

  const questions = DIFFICULTY_ORDER.map((difficulty) => {
    const pool = shuffle(quotesForDifficulty(difficulty), rng);
    const quote =
      pool.find((item) => !usedQuoteIds.has(item.id)) ?? pool[0] ?? SAMPLE_QUOTES[0];
    usedQuoteIds.add(quote.id);
    return buildQuestion(date, difficulty, quote, rng);
  });

  return {
    id: `quiz-${date}`,
    date,
    questions,
  };
}

/** Attribution line shown after a question is answered. */
export function getQuestionAttribution(question: QuizQuestion): string {
  const quote = getQuoteById(question.quoteId);
  if (!quote) return "";
  return `${quote.movieTitle} (${quote.year}) · ${quote.character}`;
}
