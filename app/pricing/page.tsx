import { FREE_SITUATION_SEARCHES_PER_DAY } from "@/lib/usage";

export const metadata = {
  title: "Plans",
};

/** Free and paid limits. Stripe checkout is stubbed until payments are connected. */
export default function PricingPage() {
  const stripeReady = Boolean(process.env.STRIPE_SECRET_KEY && process.env.STRIPE_PRICE_ID);

  return (
    <div className="flex flex-col gap-6">
      <div>
        <h1 className="text-3xl font-semibold tracking-tight sm:text-4xl">Plans</h1>
        <p className="mt-3 text-muted">
          Search, the daily quiz, and collections stay available. Situation
          search is the free daily limit.
        </p>
      </div>

      <section className="grid gap-4 sm:grid-cols-2">
        <div className="surface p-5">
          <h2 className="text-xl font-semibold">Free</h2>
          <p className="mt-3 text-3xl font-semibold">$0</p>
          <ul className="mt-4 grid gap-2 text-sm leading-6 text-muted">
            <li>Unlimited regular search and daily quiz</li>
            <li>{FREE_SITUATION_SEARCHES_PER_DAY} situation searches per day</li>
            <li>Tone filters and share cards</li>
          </ul>
        </div>
        <div className="surface p-5">
          <h2 className="text-xl font-semibold">Paid</h2>
          <p className="mt-3 text-3xl font-semibold">Unlimited</p>
          <ul className="mt-4 grid gap-2 text-sm leading-6 text-muted">
            <li>Everything in Free</li>
            <li>Unlimited situation searches</li>
            <li>Uses the profile subscription status</li>
          </ul>
          <button
            type="button"
            disabled
            className="mt-5 min-h-12 w-full rounded-2xl bg-accent px-5 font-medium text-accent-foreground opacity-60"
          >
            {stripeReady ? "Checkout ready to connect" : "Stripe checkout coming later"}
          </button>
        </div>
      </section>
    </div>
  );
}
