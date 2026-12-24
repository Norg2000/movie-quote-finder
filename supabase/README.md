# Supabase setup

Search and the daily quiz run on local sample quotes. Use these files to store the same quotes in Supabase and to enable Phase 2 accounts, collections, and quiz progress.

## 1. Create the tables

1. Open your project in [Supabase](https://supabase.com).
2. Go to **SQL Editor**.
3. Paste the contents of `schema.sql` and run it.

## 2. Add sample quotes (optional)

After the schema is in place, run `seed.sql` to insert the same short quotes the site currently shows from `lib/quotes.ts`.

## 3. Add environment variables

Copy `.env.example` to `.env.local` and fill in:

- `NEXT_PUBLIC_SUPABASE_URL`
- `NEXT_PUBLIC_SUPABASE_ANON_KEY`

Search and the quiz still read sample quotes from `lib/data.ts`. After the keys are set, signed-in users can save collections and quiz progress. Add `/auth/callback` to the Supabase Auth redirect URLs.

## Copyright note

Keep quotes short, always store movie and character attribution, and never add video, audio, or long dialogue.
