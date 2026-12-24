import { SAMPLE_QUOTES } from "@/lib/quotes";
import { searchQuotes } from "@/lib/search";
import { ARCHIVE_DAY_COUNT, getQuizForDate } from "@/lib/quizzes";
import { listPastDates } from "@/lib/dates";
import type { Quote, Quiz } from "@/lib/types";

/**
 * Data access for Phase 1.
 *
 * Pages import from this file only. Today it returns local sample data
 * so the site works before Supabase is connected. Later, these functions
 * can query Supabase and keep the same return types.
 */

export function getAllQuotes(): Quote[] {
  return SAMPLE_QUOTES;
}

export function findQuotes(query: string): Quote[] {
  return searchQuotes(query, SAMPLE_QUOTES);
}

export function getQuote(id: string): Quote | undefined {
  return SAMPLE_QUOTES.find((quote) => quote.id === id);
}

export function getDailyQuiz(date: string): Quiz {
  return getQuizForDate(date);
}

export function getArchiveQuizzes(today: string): Quiz[] {
  return listPastDates(today, ARCHIVE_DAY_COUNT).map((date) =>
    getQuizForDate(date),
  );
}
