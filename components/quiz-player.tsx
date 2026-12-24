"use client";

import Link from "next/link";
import { useEffect, useState } from "react";
import { saveDailyQuizProgress } from "@/app/actions/quiz-progress";
import { DifficultyBadge } from "@/components/difficulty-badge";
import { getQuestionAttribution } from "@/lib/quizzes";
import { DIFFICULTY_LABELS, type Quiz } from "@/lib/types";

type QuizPlayerProps = {
  quiz: Quiz;
};

type AnswerRecord = {
  difficulty: Quiz["questions"][number]["difficulty"];
  selectedAnswer: string;
  correctAnswer: string;
  attribution: string;
};

/**
 * Interactive daily quiz.
 * The score stays in the browser only. Accounts and streaks come later.
 */
export function QuizPlayer({ quiz }: QuizPlayerProps) {
  const [questionIndex, setQuestionIndex] = useState(0);
  const [selectedAnswer, setSelectedAnswer] = useState<string | null>(null);
  const [answers, setAnswers] = useState<AnswerRecord[]>([]);
  const [finished, setFinished] = useState(false);
  const [saveMessage, setSaveMessage] = useState<string | null>(null);

  const question = quiz.questions[questionIndex];
  const isLastQuestion = questionIndex === quiz.questions.length - 1;
  const answered = selectedAnswer !== null;
  const score = answers.filter(
    (answer) => answer.selectedAnswer === answer.correctAnswer,
  ).length;

  function chooseAnswer(answer: string) {
    if (answered) return;
    setSelectedAnswer(answer);
    setAnswers((current) => [
      ...current,
      {
        difficulty: question.difficulty,
        selectedAnswer: answer,
        correctAnswer: question.correctAnswer,
        attribution: getQuestionAttribution(question),
      },
    ]);
  }

  function goToNext() {
    if (isLastQuestion) {
      setFinished(true);
      return;
    }
    setQuestionIndex((current) => current + 1);
    setSelectedAnswer(null);
  }

  function restart() {
    setQuestionIndex(0);
    setSelectedAnswer(null);
    setAnswers([]);
    setFinished(false);
    setSaveMessage(null);
  }

  useEffect(() => {
    if (!finished) return;

    let cancelled = false;
    saveDailyQuizProgress(
      quiz.date,
      answers.map((answer) => ({
        difficulty: answer.difficulty,
        correct: answer.selectedAnswer === answer.correctAnswer,
      })),
    ).then((result) => {
      if (!cancelled) setSaveMessage(result.message);
    });

    return () => {
      cancelled = true;
    };
  }, [answers, finished, quiz.date]);

  if (finished) {
    const perfect = score === quiz.questions.length;

    return (
      <section className="surface p-6 sm:p-7">
        <p className="text-sm font-medium uppercase tracking-[0.18em] text-muted">
          Results
        </p>
        <h2 className="mt-2 text-3xl font-semibold tracking-tight">
          {perfect ? "Perfect run" : "Quiz complete"}
        </h2>
        <p className="mt-3 text-lg text-muted">
          You scored {score} out of {quiz.questions.length}.
        </p>
        <p className="mt-2 text-sm leading-6 text-muted">
          {score >= 4
            ? "Strong work across the harder levels."
            : "Review the answers below, then come back tomorrow for a new set."}
        </p>
        {saveMessage ? (
          <p className="mt-2 text-sm leading-6 text-muted">{saveMessage}</p>
        ) : null}

        <ol className="mt-6 grid gap-3">
          {answers.map((answer, index) => {
            const correct = answer.selectedAnswer === answer.correctAnswer;
            return (
              <li
                key={`${answer.difficulty}-${index}`}
                className="rounded-2xl border border-border bg-background px-4 py-3"
              >
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <DifficultyBadge difficulty={answer.difficulty} />
                  <span
                    className={`text-sm font-medium ${correct ? "text-success" : "text-danger"}`}
                  >
                    {correct ? "Correct" : "Missed"}
                  </span>
                </div>
                <p className="mt-2 text-sm text-foreground">
                  Answer: {answer.correctAnswer}
                </p>
                {!correct ? (
                  <p className="mt-1 text-sm text-muted">
                    You chose {answer.selectedAnswer}
                  </p>
                ) : null}
                <p className="mt-1 text-sm text-muted">{answer.attribution}</p>
              </li>
            );
          })}
        </ol>

        <div className="mt-6 flex flex-col gap-3 sm:flex-row">
          <button
            type="button"
            onClick={restart}
            className="min-h-12 rounded-2xl bg-accent px-5 font-medium text-accent-foreground"
          >
            Try again
          </button>
          <Link
            href="/quiz/archive"
            className="inline-flex min-h-12 items-center justify-center rounded-2xl border border-border px-5 font-medium"
          >
            Browse the archive
          </Link>
        </div>
      </section>
    );
  }

  return (
    <section className="surface p-5 sm:p-7">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <DifficultyBadge difficulty={question.difficulty} prominent />
        <p className="text-sm text-muted">
          Level {questionIndex + 1} of {quiz.questions.length}
        </p>
      </div>

      <ol className="mt-4 flex gap-2" aria-label="Quiz progress">
        {quiz.questions.map((item, index) => {
          const state =
            index < questionIndex
              ? "bg-accent"
              : index === questionIndex
                ? "bg-foreground"
                : "bg-border";
          return (
            <li key={item.id} className="flex-1">
              <span className={`block h-1.5 rounded-full ${state}`} />
              <span className="sr-only">
                {DIFFICULTY_LABELS[item.difficulty]}
                {index === questionIndex ? ", current level" : ""}
              </span>
            </li>
          );
        })}
      </ol>

      <h2 className="mt-6 whitespace-pre-line text-2xl leading-9 font-medium tracking-tight">
        {question.questionText}
      </h2>

      <ul className="mt-6 grid gap-3">
        {question.options.map((option) => {
          const isSelected = selectedAnswer === option;
          const isCorrect = option === question.correctAnswer;
          let optionClass =
            "w-full rounded-2xl border border-border bg-background px-4 py-3.5 text-left transition-colors hover:border-accent";

          if (answered && isCorrect) {
            optionClass =
              "w-full rounded-2xl border border-success bg-success-soft px-4 py-3.5 text-left";
          } else if (answered && isSelected && !isCorrect) {
            optionClass =
              "w-full rounded-2xl border border-danger bg-danger-soft px-4 py-3.5 text-left";
          }

          return (
            <li key={option}>
              <button
                type="button"
                onClick={() => chooseAnswer(option)}
                disabled={answered}
                className={optionClass}
              >
                {option}
              </button>
            </li>
          );
        })}
      </ul>

      {answered ? (
        <div className="mt-5 rounded-2xl bg-background p-4 text-sm">
          <p className="font-medium">
            {selectedAnswer === question.correctAnswer
              ? "Correct."
              : `Not quite. The answer is ${question.correctAnswer}.`}
          </p>
          <p className="mt-2 text-muted">{getQuestionAttribution(question)}</p>
          <button
            type="button"
            onClick={goToNext}
            className="mt-4 min-h-12 rounded-2xl bg-accent px-5 font-medium text-accent-foreground"
          >
            {isLastQuestion ? "See results" : "Next level"}
          </button>
        </div>
      ) : (
        <p className="mt-5 text-sm text-muted">Choose one answer to continue.</p>
      )}
    </section>
  );
}
