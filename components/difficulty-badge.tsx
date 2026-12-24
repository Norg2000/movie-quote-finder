import { DIFFICULTY_LABELS, type Difficulty } from "@/lib/types";

type DifficultyBadgeProps = {
  difficulty: Difficulty;
  prominent?: boolean;
};

const DIFFICULTY_STYLES: Record<Difficulty, string> = {
  easy: "bg-success-soft text-success",
  medium: "bg-accent-soft text-accent",
  hard: "bg-accent-soft text-accent",
  extra_hard: "bg-danger-soft text-danger",
  genius: "bg-foreground text-background",
};

/** Label for Easy, Medium, Hard, Extra Hard, or Genius. */
export function DifficultyBadge({
  difficulty,
  prominent = false,
}: DifficultyBadgeProps) {
  return (
    <span
      className={`inline-flex items-center rounded-full font-semibold uppercase tracking-[0.14em] ${
        prominent ? "px-3.5 py-1.5 text-sm" : "px-2.5 py-1 text-xs"
      } ${DIFFICULTY_STYLES[difficulty]}`}
    >
      {DIFFICULTY_LABELS[difficulty]}
    </span>
  );
}
