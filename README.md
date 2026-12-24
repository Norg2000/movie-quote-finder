# Movie Quote Finder

A clean, text-only site for finding short movie quotes and taking a daily quiz.

This repository currently contains **Phase 1**:

- Homepage with a search bar
- Quote search with exact and basic fuzzy matching
- Search results that show the quote, movie, year, genre, decade, character, and actor
- Daily quiz with five levels: Easy, Medium, Hard, Extra Hard, Genius
- Quiz archive for the last 14 days, with answers

Phase 1 uses sample quotes in `lib/quotes.ts`, so the site runs before Supabase is connected.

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
app/                  Pages: home, search, quiz, archive
components/           Shared UI
lib/quotes.ts         Sample quote data
lib/search.ts         Exact + fuzzy search
lib/quizzes.ts        Daily quiz builder
lib/data.ts           Data access used by pages
supabase/schema.sql   Database tables for this project
supabase/seed.sql     Optional sample quote insert
```

## Search tips

Try a few remembered words, such as `bigger boat` or `shall not pass`. Search also looks at movie titles, characters, actors, genres, and decades. A small typo like `biger boat` can still match.

## Supabase (optional for Phase 1)

1. Run `supabase/schema.sql` in the Supabase SQL editor.
2. Optionally run `supabase/seed.sql`.
3. Copy `.env.example` to `.env.local` and add your project URL and anon key.

The pages still read sample data from `lib/data.ts`. That file is the swap point for live database queries in a later phase.

## Deploy

The planned host is Vercel. Connect this GitHub repository in Vercel and it will build with `npm run build`.

## Later phases

- Phase 2: optional accounts, collections, streaks, and ranks
- Phase 3: situation search, tone filters, share cards, and Stripe subscriptions
