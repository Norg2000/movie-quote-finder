"use server";

import { revalidatePath } from "next/cache";
import { getCurrentUser } from "@/lib/auth";
import { getTodayUtc } from "@/lib/dates";
import { createSupabaseServerClient } from "@/lib/supabase/server";
import { DIFFICULTY_ORDER, type Difficulty } from "@/lib/types";

export type QuizProgressResult = {
  saved: boolean;
  message: string;
};

type AnswerInput = {
  difficulty: Difficulty;
  correct: boolean;
};

/** Save today's finished quiz for a signed-in user. Guests skip this. */
export async function saveDailyQuizProgress(
  quizDate: string,
  answers: AnswerInput[],
): Promise<QuizProgressResult> {
  const user = await getCurrentUser();
  if (!user) {
    return { saved: false, message: "Log in to save streaks and ranks." };
  }

  const today = await getTodayUtc();
  if (quizDate !== today) {
    return {
      saved: false,
      message: "Only today's quiz counts toward streaks and ranks.",
    };
  }

  if (answers.length !== DIFFICULTY_ORDER.length) {
    return { saved: false, message: "Finish every level before saving." };
  }

  const completed = answers.map((answer) => answer.difficulty);
  const correct = answers
    .filter((answer) => answer.correct)
    .map((answer) => answer.difficulty);
  const score = correct.length;

  const supabase = await createSupabaseServerClient();
  if (!supabase) {
    return { saved: false, message: "Accounts are not connected yet." };
  }

  const { error } = await supabase.rpc("record_daily_quiz", {
    p_date: quizDate,
    p_score: score,
    p_completed: completed,
    p_correct: correct,
  });

  if (error) {
    return { saved: false, message: error.message };
  }

  revalidatePath("/profile");
  return { saved: true, message: "Today's quiz is saved to your profile." };
}
