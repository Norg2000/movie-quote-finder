import Link from "next/link";
import { TONE_FILTERS, type ToneFilter } from "@/lib/tones";

type ToneFiltersProps = {
  basePath: string;
  query?: string;
  activeTone: ToneFilter | null;
  queryKey?: string;
};

/** Tone chips that keep the current search or situation text. */
export function ToneFilters({
  basePath,
  query = "",
  activeTone,
  queryKey = "q",
}: ToneFiltersProps) {
  function hrefFor(tone: ToneFilter | null): string {
    const params = new URLSearchParams();
    if (query) params.set(queryKey, query);
    if (tone) params.set("tone", tone);
    const suffix = params.toString();
    return suffix ? `${basePath}?${suffix}` : basePath;
  }

  return (
    <div className="flex flex-wrap gap-2" aria-label="Tone filters">
      <Link
        href={hrefFor(null)}
        className={`rounded-full border px-3.5 py-1.5 text-sm ${
          activeTone
            ? "border-border text-muted"
            : "border-accent bg-accent-soft text-foreground"
        }`}
      >
        Any tone
      </Link>
      {TONE_FILTERS.map((tone) => (
        <Link
          key={tone}
          href={hrefFor(tone)}
          className={`rounded-full border px-3.5 py-1.5 text-sm capitalize ${
            activeTone === tone
              ? "border-accent bg-accent-soft text-foreground"
              : "border-border text-muted"
          }`}
        >
          {tone}
        </Link>
      ))}
    </div>
  );
}
