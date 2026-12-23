import { connection } from "next/server";

/**
 * Date helpers for the daily quiz.
 *
 * Quizzes use UTC dates so every visitor sees the same "today"
 * on a given calendar day, even if their local timezone differs.
 */

const DATE_PATTERN = /^\d{4}-\d{2}-\d{2}$/;

/** Format a Date as YYYY-MM-DD in UTC. */
export function formatUtcDate(date: Date): string {
  return date.toISOString().slice(0, 10);
}

/**
 * Today's UTC date.
 * `connection()` tells Next.js this value is only known at request time,
 * so the daily quiz does not freeze on the date of the last build.
 */
export async function getTodayUtc(): Promise<string> {
  await connection();
  return formatUtcDate(new Date());
}

/** True when a string looks like YYYY-MM-DD and is a real calendar date. */
export function isValidDateString(value: string): boolean {
  if (!DATE_PATTERN.test(value)) return false;
  const parsed = new Date(`${value}T00:00:00.000Z`);
  return !Number.isNaN(parsed.getTime()) && formatUtcDate(parsed) === value;
}

/** Shift a YYYY-MM-DD date by a number of days. Negative goes backward. */
export function addUtcDays(dateString: string, days: number): string {
  const date = new Date(`${dateString}T00:00:00.000Z`);
  date.setUTCDate(date.getUTCDate() + days);
  return formatUtcDate(date);
}

/**
 * The last `count` dates before today, newest first.
 * Today itself is left out because that quiz is still in play.
 */
export function listPastDates(today: string, count: number): string[] {
  return Array.from({ length: count }, (_, index) =>
    addUtcDays(today, -(index + 1)),
  );
}

/** Friendly label such as "Tuesday, December 23, 2026". */
export function formatLongDate(dateString: string): string {
  const date = new Date(`${dateString}T00:00:00.000Z`);
  return new Intl.DateTimeFormat("en-US", {
    weekday: "long",
    month: "long",
    day: "numeric",
    year: "numeric",
    timeZone: "UTC",
  }).format(date);
}
