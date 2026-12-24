/**
 * Shared TypeScript types for Phase 1.
 * These match the Supabase tables, using camelCase in the app.
 */

/** The five daily quiz difficulty levels. */
export type Difficulty =
  | "easy"
  | "medium"
  | "hard"
  | "extra_hard"
  | "genius";

/** One short, attributed movie quote. */
export type Quote = {
  id: string;
  quoteText: string;
  movieTitle: string;
  year: number;
  genre: string;
  decade: string;
  character: string;
  actor: string;
  toneTags: string[];
  difficultyHint: Difficulty;
};

/** One multiple-choice question inside a daily quiz. */
export type QuizQuestion = {
  id: string;
  quizId: string;
  difficulty: Difficulty;
  questionText: string;
  correctAnswer: string;
  options: string[];
  quoteId: string;
};

/** A full quiz for one calendar date (UTC). */
export type Quiz = {
  id: string;
  date: string;
  questions: QuizQuestion[];
};

/** Human-readable labels for each difficulty. */
export const DIFFICULTY_LABELS: Record<Difficulty, string> = {
  easy: "Easy",
  medium: "Medium",
  hard: "Hard",
  extra_hard: "Extra Hard",
  genius: "Genius",
};

/** Display order for the five quiz levels. */
export const DIFFICULTY_ORDER: Difficulty[] = [
  "easy",
  "medium",
  "hard",
  "extra_hard",
  "genius",
];
