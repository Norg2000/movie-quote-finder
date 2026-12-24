import { Suspense } from "react";
import Link from "next/link";
import { getArchiveQuizzes } from "@/lib/data";
import { formatLongDate, getTodayUtc } from "@/lib/dates";

export const metadata = {
  title: "Quiz Archive",
};

/** Lists recent past quizzes. Each one can be opened with answers shown. */
export default function QuizArchivePage() {
  return (
    <div className="flex flex-col gap-6">
      <div>
        <h1 className="text-3xl font-semibold tracking-tight sm:text-4xl">
          Quiz archive
        </h1>
        <p className="mt-3 text-muted">
          Past daily quizzes stay here with the correct answers. The archive
          keeps the last 14 days.
        </p>
      </div>

      <Suspense fallback={<p className="text-muted">Loading past quizzes…</p>}>
        <ArchiveList />
      </Suspense>
    </div>
  );
}

async function ArchiveList() {
  const today = await getTodayUtc();
  const quizzes = getArchiveQuizzes(today);

  return (
    <ul className="grid gap-3">
      {quizzes.map((quiz) => (
        <li key={quiz.id}>
          <Link
            href={`/quiz/archive/${quiz.date}`}
            className="surface flex flex-col gap-1 p-4 transition-colors hover:border-accent sm:flex-row sm:items-center sm:justify-between"
          >
            <span className="font-medium">{formatLongDate(quiz.date)}</span>
            <span className="text-sm text-muted">5 levels · view answers</span>
          </Link>
        </li>
      ))}
    </ul>
  );
}
