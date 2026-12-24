import { Suspense } from "react";
import { QuoteCard } from "@/components/quote-card";
import { SearchForm } from "@/components/search-form";
import { ToneFilters } from "@/components/tone-filters";
import { findQuotes, getAllQuotes } from "@/lib/data";
import { cleanQuery } from "@/lib/search";
import { cleanTone, filterQuotesByTone } from "@/lib/tones";

export const metadata = {
  title: "Search",
};

/**
 * Search results live at /search?q=...
 * searchParams is request-time data, so the results sit inside Suspense.
 */
type SearchPageProps = {
  searchParams: Promise<{ q?: string | string[]; tone?: string | string[] }>;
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
  const tone = cleanTone(params.tone);
  const matched = query ? findQuotes(query) : tone ? getAllQuotes() : [];
  const results = filterQuotesByTone(matched, tone);
  const visible = tone && !query ? results.slice(0, 40) : results;

  return (
    <>
      <SearchForm defaultValue={query} tone={tone ?? undefined} />
      <ToneFilters basePath="/search" query={query} activeTone={tone} />

      {!query && !tone ? (
        <p className="text-muted">Type a quote, movie, character, actor, genre, or decade.</p>
      ) : visible.length === 0 ? (
        <p className="surface p-5 text-muted">
          No quotes matched{query ? ` “${query}”` : ""}
          {tone ? ` with a ${tone} tone` : ""}. Try a shorter phrase or another tone.
        </p>
      ) : (
        <div className="flex flex-col gap-4">
          <p className="text-sm text-muted">
            {visible.length}
            {tone && !query && results.length > visible.length
              ? ` of ${results.length}`
              : ""}{" "}
            {visible.length === 1 ? "result" : "results"}
            {query ? ` for “${query}”` : ""}
            {tone ? ` · ${tone}` : ""}
          </p>
          {visible.map((quote) => (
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
