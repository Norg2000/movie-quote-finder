import { Suspense } from "react";
import Link from "next/link";
import { QuizPlayer } from "@/components/quiz-player";
import { getDailyQuiz } from "@/lib/data";
import { formatLongDate, getTodayUtc } from "@/lib/dates";

export const metadata = {
  title: "Daily Quiz",
};

/** Today's five-level quiz. The date is resolved at request time. */
export default function QuizPage() {
  return (
    <div className="flex flex-col gap-6">
      <div>
        <h1 className="text-3xl font-semibold tracking-tight">Daily quiz</h1>
        <p className="mt-2 text-muted">
          Work through Easy, Medium, Hard, Extra Hard, and Genius.
        </p>
      </div>

      <Suspense fallback={<p className="text-muted">Loading today&apos;s quiz…</p>}>
        <TodaysQuiz />
      </Suspense>
    </div>
  );
}

async function TodaysQuiz() {
  const today = await getTodayUtc();
  const quiz = getDailyQuiz(today);

  return (
    <>
      <p className="text-sm text-muted">{formatLongDate(today)} · UTC</p>
      <QuizPlayer quiz={quiz} />
      <p className="text-sm text-muted">
        Looking for yesterday&apos;s answers?{" "}
        <Link href="/quiz/archive" className="underline decoration-border underline-offset-4">
          Open the archive
        </Link>
        .
      </p>
    </>
  );
}
