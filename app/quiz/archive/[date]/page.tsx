import { Suspense } from "react";
import Link from "next/link";
import { notFound } from "next/navigation";
import { QuizReview } from "@/components/quiz-review";
import { getDailyQuiz } from "@/lib/data";
import {
  addUtcDays,
  formatLongDate,
  getTodayUtc,
  isValidDateString,
} from "@/lib/dates";
import { ARCHIVE_DAY_COUNT } from "@/lib/quizzes";

export const metadata = {
  title: "Past Quiz",
};

type ArchivedQuizPageProps = {
  params: Promise<{ date: string }>;
};

/** One archived quiz, with answers visible. */
export default function ArchivedQuizPage({ params }: ArchivedQuizPageProps) {
  return (
    <Suspense fallback={<p className="text-muted">Loading quiz…</p>}>
      <ArchivedQuiz params={params} />
    </Suspense>
  );
}

async function ArchivedQuiz({ params }: ArchivedQuizPageProps) {
  const { date } = await params;
  const today = await getTodayUtc();

  if (!isValidDateString(date)) {
    notFound();
  }

  const oldest = addUtcDays(today, -ARCHIVE_DAY_COUNT);
  const isToday = date === today;
  const isFuture = date > today;
  const isTooOld = date < oldest;

  // Today's quiz is playable on /quiz. The archive is for past dates only.
  if (isToday || isFuture || isTooOld) {
    notFound();
  }

  const quiz = getDailyQuiz(date);

  return (
    <div className="flex flex-col gap-6">
      <div>
        <p className="text-sm text-muted">
          <Link href="/quiz/archive" className="underline underline-offset-4">
            Archive
          </Link>
        </p>
        <h1 className="mt-2 text-3xl font-semibold tracking-tight sm:text-4xl">
          {formatLongDate(date)}
        </h1>
        <p className="mt-3 text-muted">Answers are shown for study and review.</p>
      </div>
      <QuizReview quiz={quiz} />
    </div>
  );
}
