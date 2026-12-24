import type { Difficulty } from "@/lib/types";
import { DIFFICULTY_ORDER } from "@/lib/types";

export type RankName = "Curious" | "Regular" | "Scholar" | "Expert";

export type MasteryRow = {
  difficulty: Difficulty;
  timesCompleted: number;
  timesCorrect: number;
};

/** Rank rules shown on the profile page. */
export const RANK_RULES: { rank: RankName; detail: string }[] = [
  { rank: "Curious", detail: "Create an account and start exploring." },
  { rank: "Regular", detail: "Finish at least one daily quiz." },
  {
    rank: "Scholar",
    detail: "Finish 3 daily quizzes and complete every difficulty once.",
  },
  {
    rank: "Expert",
    detail: "Keep a 7-day streak, complete every difficulty, and get 10 answers right.",
  },
];

/** Next rank the player has not reached yet. */
export function nextRank(rank: RankName): RankName | null {
  if (rank === "Curious") return "Regular";
  if (rank === "Regular") return "Scholar";
  if (rank === "Scholar") return "Expert";
  return null;
}

/** Levels the user has finished at least once. */
export function completedDifficulties(rows: MasteryRow[]): Difficulty[] {
  return DIFFICULTY_ORDER.filter((difficulty) =>
    rows.some((row) => row.difficulty === difficulty && row.timesCompleted > 0),
  );
}
