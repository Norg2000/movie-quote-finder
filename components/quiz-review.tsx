import { DifficultyBadge } from "@/components/difficulty-badge";
import { getQuestionAttribution } from "@/lib/quizzes";
import type { Quiz } from "@/lib/types";

type QuizReviewProps = {
  quiz: Quiz;
};

/** Read-only view of a past quiz, with every correct answer revealed. */
export function QuizReview({ quiz }: QuizReviewProps) {
  return (
    <ol className="grid gap-4">
      {quiz.questions.map((question, index) => (
        <li key={question.id} className="surface p-5 sm:p-6">
          <div className="flex flex-wrap items-center justify-between gap-3">
            <DifficultyBadge difficulty={question.difficulty} prominent />
            <p className="text-sm text-muted">
              Level {index + 1} of {quiz.questions.length}
            </p>
          </div>
          <p className="mt-4 whitespace-pre-line text-lg leading-8">
            {question.questionText}
          </p>
          <p className="mt-4 text-sm">
            <span className="font-medium">Answer: </span>
            {question.correctAnswer}
          </p>
          <p className="mt-2 text-sm text-muted">
            {getQuestionAttribution(question)}
          </p>
        </li>
      ))}
    </ol>
  );
}
