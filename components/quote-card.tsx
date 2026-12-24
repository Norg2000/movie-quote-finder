import Link from "next/link";
import { SaveQuoteButton } from "@/components/save-quote-button";
import type { Quote } from "@/lib/types";

type QuoteCardProps = {
  quote: Quote;
  /** Search results can offer a save action. Collection pages already have one. */
  allowSave?: boolean;
  /** Short explanation used by situation search. */
  whyFits?: string;
};

/** One search result: the short quote plus full attribution. */
export function QuoteCard({ quote, allowSave = false, whyFits }: QuoteCardProps) {
  return (
    <article className="surface p-5 sm:p-6">
      <blockquote className="text-xl leading-8 tracking-tight">
        “{quote.quoteText}”
      </blockquote>
      <dl className="mt-5 grid gap-3 text-sm sm:grid-cols-2">
        <div>
          <dt className="text-xs font-medium uppercase tracking-wide text-muted">
            Movie
          </dt>
          <dd className="mt-1 text-foreground">
            {quote.movieTitle} ({quote.year})
          </dd>
        </div>
        <div>
          <dt className="text-xs font-medium uppercase tracking-wide text-muted">
            Character
          </dt>
          <dd className="mt-1 text-foreground">{quote.character}</dd>
        </div>
        <div>
          <dt className="text-xs font-medium uppercase tracking-wide text-muted">
            Actor
          </dt>
          <dd className="mt-1 text-foreground">{quote.actor}</dd>
        </div>
        <div>
          <dt className="text-xs font-medium uppercase tracking-wide text-muted">
            Year
          </dt>
          <dd className="mt-1 text-foreground">{quote.year}</dd>
        </div>
        <div>
          <dt className="text-xs font-medium uppercase tracking-wide text-muted">
            Genre
          </dt>
          <dd className="mt-1 text-foreground">{quote.genre}</dd>
        </div>
        <div>
          <dt className="text-xs font-medium uppercase tracking-wide text-muted">
            Decade
          </dt>
          <dd className="mt-1 text-foreground">{quote.decade}</dd>
        </div>
      </dl>
      {whyFits ? (
        <p className="mt-4 text-sm leading-6 text-muted">{whyFits}</p>
      ) : null}
      <div className="mt-4 flex flex-wrap gap-4">
        <Link
          href={`/share/${quote.id}`}
          className="text-sm font-medium text-accent underline-offset-4 hover:underline"
        >
          Share card
        </Link>
      </div>
      {allowSave ? <SaveQuoteButton quoteId={quote.id} /> : null}
    </article>
  );
}
