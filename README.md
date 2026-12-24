# Movie Quote Finder

A clean, text-only site for finding short movie quotes and taking a daily quiz.

This repository contains Phase 1 and Phase 2.

Phase 1, still open to guests:

- Homepage with a search bar
- Quote search with exact and basic fuzzy matching
- Search results that show the quote, movie, year, genre, decade, character, and actor
- Daily quiz with five levels: Easy, Medium, Hard, Extra Hard, Genius
- Quiz archive for the last 14 days, with answers

Phase 2, optional accounts:

- Sign up or log in with email and password, or a magic link
- Private and public quote collections
- Daily quiz streak, difficulty mastery, and ranks from Curious to Expert
- A profile page with streak and rank

Search and the daily quiz use sample quotes in `lib/quotes.ts`, so guests can use the site before Supabase is connected. Accounts, collections, and saved progress need the Supabase URL and anon key.

## Copyright rules

- Only short quotes
- Always show movie and character attribution
- No video, audio, or long dialogue
- The site is a discovery and reference tool

## Tech stack

- Next.js App Router, React, Tailwind CSS, TypeScript
- Supabase schema is ready in `supabase/`
- Stripe and Vercel come in later phases

## Run locally

```bash
npm install
npm run dev
```

Open [http://localhost:3000](http://localhost:3000).

Useful scripts:

- `npm run dev` — start the development server
- `npm run build` — production build
- `npm run lint` — check the code with ESLint

## Project layout

```text
app/                  Pages: home, search, quiz, archive, login, profile, collections
components/           Shared UI
lib/quotes.ts         Sample quote data
lib/search.ts         Exact + fuzzy search
lib/quizzes.ts        Daily quiz builder
lib/data.ts           Data access used by pages
lib/supabase/         Cookie-aware Supabase clients
supabase/schema.sql   Database tables for this project
supabase/seed.sql     Optional sample quote insert
```

## Search tips

Try a few remembered words, such as `bigger boat` or `shall not pass`. Search also looks at movie titles, characters, actors, genres, and decades. A small typo like `biger boat` can still match.

## Supabase (required for accounts)

1. Run `supabase/schema.sql` in the Supabase SQL editor. Re-run it after pulling Phase 2 so the new columns, mastery table, and quiz function exist.
2. Optionally run `supabase/seed.sql`. Collections can save sample quotes without the seed.
3. Copy `.env.example` to `.env.local` and add your project URL and anon key.
4. In Supabase Auth, add `http://localhost:3000/auth/callback` and the production `/auth/callback` URL to the redirect allow list.
5. Enable Email auth. Turn on magic links if you want passwordless login.

Search and the quiz still read sample data from `lib/data.ts`. Accounts store profiles, collections, streaks, and ranks in Supabase.

## Situation search, tones, and cards

- `/situations` finds short quotes for a real-life description and explains why each line fits.
- Tone filters on search and situation search can be combined with the current query.
- Each quote card links to a share page with copyable text and a downloadable image.
- Free use allows 5 situation searches per day. Paid status is read from the profile. Stripe checkout is stubbed until `STRIPE_SECRET_KEY` and `STRIPE_PRICE_ID` are set.
- Re-run `supabase/schema.sql` after pulling Phase 3 so the situation usage table exists.

## Deploy

The planned host is Vercel. Connect this GitHub repository in Vercel and it will build with `npm run build`.

## Later phases

- Connect Stripe checkout and mark profiles as paid after a successful subscription.
