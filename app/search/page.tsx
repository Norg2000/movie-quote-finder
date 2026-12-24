import { Suspense } from "react";
import { QuoteCard } from "@/components/quote-card";
import { SearchForm } from "@/components/search-form";
import { findQuotes } from "@/lib/data";
import { cleanQuery } from "@/lib/search";

export const metadata = {
  title: "Search",
};

/**
 * Search results live at /search?q=...
 * searchParams is request-time data, so the results sit inside Suspense.
 */
type SearchPageProps = {
  searchParams: Promise<{ q?: string | string[] }>;
};

export default function SearchPage({ searchParams }: SearchPageProps) {
  return (
    <div className="flex flex-col gap-6">
      <div>
        <h1 className="text-3xl font-semibold tracking-tight sm:text-4xl">
          Search quotes
        </h1>
        <p className="mt-3 text-muted">
          Exact matches rank first. Common typos can still find a line.
        </p>
      </div>

      <Suspense fallback={<SearchFallback />}>
        <SearchResults searchParams={searchParams} />
      </Suspense>
    </div>
  );
}

async function SearchResults({ searchParams }: SearchPageProps) {
  const params = await searchParams;
  const query = cleanQuery(params.q);
  const results = query ? findQuotes(query) : [];

  return (
    <>
      <SearchForm defaultValue={query} />

      {!query ? (
        <p className="text-muted">Type a quote, movie, character, actor, genre, or decade.</p>
      ) : results.length === 0 ? (
        <p className="surface p-5 text-muted">
          No quotes matched “{query}”. Try a shorter phrase or a movie title.
        </p>
      ) : (
        <div className="flex flex-col gap-4">
          <p className="text-sm text-muted">
            {results.length} {results.length === 1 ? "result" : "results"} for “
            {query}”
          </p>
          {results.map((quote) => (
            <QuoteCard key={quote.id} quote={quote} allowSave />
          ))}
        </div>
      )}
    </>
  );
}

function SearchFallback() {
  return <p className="text-muted">Searching sample quotes…</p>;
}
