# Supabase setup

Phase 1 of the website runs on local sample quotes. Use these files when you are ready to store the same data in Supabase.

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

The app does not read live data yet. `lib/data.ts` is the single place to switch from sample quotes to Supabase in a later phase.

## Copyright note

Keep quotes short, always store movie and character attribution, and never add video, audio, or long dialogue.
