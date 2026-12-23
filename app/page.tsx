import Link from "next/link";
import { SearchForm } from "@/components/search-form";

const SAMPLE_SEARCHES = ["bigger boat", "force", "chocolates", "shall not pass"];

/** Homepage: search first, then a short path into today's quiz. */
export default function HomePage() {
  return (
    <div className="flex flex-col gap-10">
      <section className="flex flex-col gap-4">
        <p className="text-sm font-medium uppercase tracking-[0.2em] text-muted">
          Text-only movie quotes
        </p>
        <h1 className="text-4xl font-semibold tracking-tight sm:text-5xl">
          Find the line you half-remember.
        </h1>
        <p className="max-w-2xl text-lg leading-8 text-muted">
          Search a few words from a movie quote. Results always show the movie,
          year, character, and actor.
        </p>
        <SearchForm autoFocus />
        <div className="flex flex-wrap gap-2">
          {SAMPLE_SEARCHES.map((query) => (
            <Link
              key={query}
              href={`/search?q=${encodeURIComponent(query)}`}
              className="rounded-full border border-border bg-card px-3 py-1.5 text-sm text-muted hover:border-accent hover:text-foreground"
            >
              {query}
            </Link>
          ))}
        </div>
      </section>

      <section className="rounded-2xl border border-border bg-card p-6">
        <h2 className="text-2xl font-semibold">Today&apos;s quiz</h2>
        <p className="mt-3 leading-7 text-muted">
          Five questions, one for each level: Easy, Medium, Hard, Extra Hard,
          and Genius. Past quizzes stay in the archive with answers.
        </p>
        <div className="mt-5 flex flex-col gap-3 sm:flex-row">
          <Link
            href="/quiz"
            className="inline-flex min-h-12 items-center justify-center rounded-2xl bg-accent px-5 font-medium text-accent-foreground"
          >
            Take today&apos;s quiz
          </Link>
          <Link
            href="/quiz/archive"
            className="inline-flex min-h-12 items-center justify-center rounded-2xl border border-border px-5 font-medium"
          >
            Browse the archive
          </Link>
        </div>
      </section>
    </div>
  );
}
