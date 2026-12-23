import type { Quote } from "@/lib/types";

type QuoteCardProps = {
  quote: Quote;
};

/** One search result: the short quote plus full attribution. */
export function QuoteCard({ quote }: QuoteCardProps) {
  return (
    <article className="rounded-2xl border border-border bg-card p-5 shadow-sm">
      <blockquote className="text-lg leading-8">“{quote.quoteText}”</blockquote>
      <dl className="mt-4 grid gap-2 text-sm text-muted sm:grid-cols-2">
        <div>
          <dt className="font-medium text-foreground">Movie</dt>
          <dd>
            {quote.movieTitle} ({quote.year})
          </dd>
        </div>
        <div>
          <dt className="font-medium text-foreground">Character</dt>
          <dd>{quote.character}</dd>
        </div>
        <div>
          <dt className="font-medium text-foreground">Actor</dt>
          <dd>{quote.actor}</dd>
        </div>
        <div>
          <dt className="font-medium text-foreground">Year</dt>
          <dd>{quote.year}</dd>
        </div>
      </dl>
    </article>
  );
}
