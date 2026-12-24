import Link from "next/link";
import { SearchForm } from "@/components/search-form";

const SAMPLE_SEARCHES = ["bigger boat", "i am groot", "chocolates", "shall not pass"];

/** Homepage: search first, then a short path into today's quiz. */
export default function HomePage() {
  return (
    <div className="flex flex-col gap-10">
      <section className="flex flex-col gap-5">
        <p className="text-sm font-medium uppercase tracking-[0.22em] text-muted">
          Text-only movie quotes
        </p>
        <h1 className="max-w-xl text-4xl font-semibold tracking-tight sm:text-5xl sm:leading-[1.1]">
          Find the line you half-remember.
        </h1>
        <p className="max-w-2xl text-lg leading-8 text-muted">
          Search a few words from a movie quote. Results always show the movie,
          year, genre, decade, character, and actor.
        </p>
        <SearchForm autoFocus />
        <Link
          href="/situations"
          className="text-sm font-medium text-accent underline-offset-4 hover:underline"
        >
          Or describe a situation instead
        </Link>
        <div className="flex flex-wrap gap-2">
          {SAMPLE_SEARCHES.map((query) => (
            <Link
              key={query}
              href={`/search?q=${encodeURIComponent(query)}`}
              className="rounded-full border border-border bg-card px-3.5 py-1.5 text-sm text-muted transition-colors hover:border-accent hover:text-foreground"
            >
              {query}
            </Link>
          ))}
        </div>
      </section>

      <section className="surface p-6 sm:p-7">
        <p className="text-sm font-medium uppercase tracking-[0.18em] text-muted">
          Daily challenge
        </p>
        <h2 className="mt-2 text-2xl font-semibold tracking-tight">Today&apos;s quiz</h2>
        <p className="mt-3 leading-7 text-muted">
          Five questions, one for each level: Easy, Medium, Hard, Extra Hard,
          and Genius. Past quizzes stay in the archive with answers.
        </p>
        <div className="mt-6 flex flex-col gap-3 sm:flex-row">
          <Link
            href="/quiz"
            className="inline-flex min-h-12 items-center justify-center rounded-2xl bg-accent px-5 font-medium text-accent-foreground transition-opacity hover:opacity-90"
          >
            Take today&apos;s quiz
          </Link>
          <Link
            href="/quiz/archive"
            className="inline-flex min-h-12 items-center justify-center rounded-2xl border border-border bg-background px-5 font-medium transition-colors hover:border-accent"
          >
            Browse the archive
          </Link>
        </div>
      </section>
    </div>
  );
}
