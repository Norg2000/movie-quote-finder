import { DIFFICULTY_LABELS, type Difficulty } from "@/lib/types";

type DifficultyBadgeProps = {
  difficulty: Difficulty;
};

/** Small label for Easy, Medium, Hard, Extra Hard, or Genius. */
export function DifficultyBadge({ difficulty }: DifficultyBadgeProps) {
  return (
    <span className="inline-flex rounded-full border border-border bg-background px-2.5 py-1 text-xs font-medium uppercase tracking-wide text-muted">
      {DIFFICULTY_LABELS[difficulty]}
    </span>
  );
}
