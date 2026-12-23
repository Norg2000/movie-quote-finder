"use client";

import { useState } from "react";
import { DifficultyBadge } from "@/components/difficulty-badge";
import { getQuestionAttribution } from "@/lib/quizzes";
import type { Quiz } from "@/lib/types";

type QuizPlayerProps = {
  quiz: Quiz;
};

/**
 * Interactive daily quiz.
 * Phase 1 keeps the score in the browser only. Accounts and streaks come later.
 */
export function QuizPlayer({ quiz }: QuizPlayerProps) {
  const [questionIndex, setQuestionIndex] = useState(0);
  const [selectedAnswer, setSelectedAnswer] = useState<string | null>(null);
  const [score, setScore] = useState(0);
  const [finished, setFinished] = useState(false);

  const question = quiz.questions[questionIndex];
  const isLastQuestion = questionIndex === quiz.questions.length - 1;
  const answered = selectedAnswer !== null;

  function chooseAnswer(answer: string) {
    if (answered) return;
    setSelectedAnswer(answer);
    if (answer === question.correctAnswer) {
      setScore((current) => current + 1);
    }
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
    setScore(0);
    setFinished(false);
  }

  if (finished) {
    return (
      <section className="rounded-2xl border border-border bg-card p-6">
        <h2 className="text-2xl font-semibold">Quiz complete</h2>
        <p className="mt-3 text-muted">
          You scored {score} out of {quiz.questions.length}.
        </p>
        <p className="mt-2 text-sm text-muted">
          Come back tomorrow for a new set of five levels.
        </p>
        <button
          type="button"
          onClick={restart}
          className="mt-6 min-h-11 rounded-2xl bg-accent px-5 font-medium text-accent-foreground"
        >
          Try again
        </button>
      </section>
    );
  }

  return (
    <section className="rounded-2xl border border-border bg-card p-5 sm:p-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <DifficultyBadge difficulty={question.difficulty} />
        <p className="text-sm text-muted">
          Question {questionIndex + 1} of {quiz.questions.length}
        </p>
      </div>

      <h2 className="mt-4 whitespace-pre-line text-xl leading-8 font-medium">
        {question.questionText}
      </h2>

      <ul className="mt-6 grid gap-3">
        {question.options.map((option) => {
          const isSelected = selectedAnswer === option;
          const isCorrect = option === question.correctAnswer;
          let optionClass =
            "w-full rounded-2xl border border-border bg-background px-4 py-3 text-left transition-colors hover:border-accent";

          if (answered && isCorrect) {
            optionClass =
              "w-full rounded-2xl border border-accent bg-accent/10 px-4 py-3 text-left";
          } else if (answered && isSelected && !isCorrect) {
            optionClass =
              "w-full rounded-2xl border border-border bg-background px-4 py-3 text-left opacity-70";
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
            className="mt-4 min-h-11 rounded-2xl bg-accent px-5 font-medium text-accent-foreground"
          >
            {isLastQuestion ? "See score" : "Next level"}
          </button>
        </div>
      ) : null}
    </section>
  );
}
