import { Suspense } from "react";
import Link from "next/link";
import { notFound } from "next/navigation";
import { ShareQuoteCard } from "@/components/share-quote-card";
import { getQuote } from "@/lib/data";

export const metadata = {
  title: "Share quote",
};

type SharePageProps = {
  params: Promise<{ id: string }>;
};

/** A clean text card for one short, attributed quote. */
export default function ShareQuotePage({ params }: SharePageProps) {
  return (
    <Suspense fallback={<p className="text-muted">Loading quote card…</p>}>
      <ShareQuote quoteParams={params} />
    </Suspense>
  );
}

async function ShareQuote({
  quoteParams,
}: {
  quoteParams: Promise<{ id: string }>;
}) {
  const { id } = await quoteParams;
  const quote = getQuote(id);
  if (!quote) notFound();

  return (
    <div className="flex flex-col gap-6">
      <div>
        <h1 className="text-3xl font-semibold tracking-tight sm:text-4xl">
          Share this quote
        </h1>
        <p className="mt-3 text-muted">
          The card includes the short quote, the character, and the movie.
        </p>
      </div>
      <ShareQuoteCard quote={quote} />
      <Link href="/search" className="text-sm underline underline-offset-4">
        Back to search
      </Link>
    </div>
  );
}
