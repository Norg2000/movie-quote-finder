import { Suspense } from "react";
import Link from "next/link";
import { submitSituationSearch } from "@/app/actions/situations";
import { QuoteCard } from "@/components/quote-card";
import { ToneFilters } from "@/components/tone-filters";
import { getAllQuotes } from "@/lib/data";
import { cleanSituation, findQuotesForSituation } from "@/lib/situations";
import { cleanTone } from "@/lib/tones";
import {
  FREE_SITUATION_SEARCHES_PER_DAY,
  peekSituationAccess,
  situationResultsUnlocked,
} from "@/lib/usage";

export const metadata = {
  title: "Situation search",
};

type SituationsPageProps = {
  searchParams: Promise<{
    q?: string | string[];
    tone?: string | string[];
    limited?: string | string[];
  }>;
};

/** Describe a real-life situation and get short quotes that fit it. */
export default function SituationsPage({ searchParams }: SituationsPageProps) {
  return (
    <div className="flex flex-col gap-6">
      <div>
        <h1 className="text-3xl font-semibold tracking-tight sm:text-4xl">
          Situation search
        </h1>
        <p className="mt-3 text-muted">
          Describe what is happening. Results stay short and attributed, with a
          note on why each line fits.
        </p>
      </div>
      <Suspense fallback={<p className="text-muted">Loading situation search…</p>}>
        <SituationResults searchParams={searchParams} />
      </Suspense>
    </div>
  );
}

async function SituationResults({ searchParams }: SituationsPageProps) {
  const params = await searchParams;
  const situation = cleanSituation(params.q);
  const tone = cleanTone(params.tone);
  const limited = (Array.isArray(params.limited) ? params.limited[0] : params.limited) === "1";
  const access = await peekSituationAccess();
  const unlocked = situation ? await situationResultsUnlocked(situation) : false;
  const blocked = Boolean(situation) && !unlocked && !access.paid;
  const matches =
    situation && unlocked && !limited
      ? findQuotesForSituation(situation, getAllQuotes(), tone)
      : [];

  return (
    <>
      <form action={submitSituationSearch} className="surface flex flex-col gap-3 p-4">
        <label htmlFor="situation" className="text-sm font-medium">
          What is going on?
        </label>
        <textarea
          id="situation"
          name="situation"
          required
          maxLength={280}
          defaultValue={situation}
          rows={4}
          placeholder="I have a big meeting and I am nervous about speaking up."
          className="rounded-2xl border border-border bg-background px-4 py-3"
        />
        {tone ? <input type="hidden" name="tone" value={tone} /> : null}
        <button
          type="submit"
          className="min-h-12 rounded-2xl bg-accent px-5 font-medium text-accent-foreground"
        >
          Find quotes
        </button>
      </form>

      <ToneFilters
        basePath="/situations"
        query={situation}
        activeTone={tone}
      />

      <p className="text-sm text-muted">
        {access.paid
          ? "Paid plan: unlimited situation searches."
          : `Free plan: ${access.remaining ?? 0} of ${FREE_SITUATION_SEARCHES_PER_DAY} situation searches left today.`}{" "}
        <Link href="/pricing" className="underline underline-offset-4">
          See plans
        </Link>
      </p>

      {limited || (blocked && access.remaining === 0) ? (
        <p className="surface p-5 text-muted">
          You have used today&apos;s free situation searches. Regular search and
          the daily quiz stay open.{" "}
          <Link href="/pricing" className="underline underline-offset-4">
            Paid plans
          </Link>{" "}
          will lift this limit.
        </p>
      ) : null}

      {blocked && access.remaining !== 0 ? (
        <p className="surface p-5 text-muted">
          Use Find quotes to run this situation search.
        </p>
      ) : null}

      {situation && unlocked && !limited ? (
        matches.length === 0 ? (
          <p className="surface p-5 text-muted">
            No quotes fit that description{tone ? ` with a ${tone} tone` : ""}.
            Try a shorter situation or another tone.
          </p>
        ) : (
          <div className="flex flex-col gap-4">
            <p className="text-sm text-muted">
              {matches.length} {matches.length === 1 ? "quote" : "quotes"} for this situation
              {tone ? ` · ${tone}` : ""}
            </p>
            {matches.map((match) => (
              <QuoteCard
                key={match.quote.id}
                quote={match.quote}
                allowSave
                whyFits={match.whyFits}
              />
            ))}
          </div>
        )
      ) : null}
    </>
  );
}
