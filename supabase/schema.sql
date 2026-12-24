-- Movie Quote Finder — Supabase schema
-- Run this in the Supabase SQL editor.
-- Phase 1 only needs the tables to exist; the website still uses sample data
-- until you connect the app and seed the quotes table.

create extension if not exists "pgcrypto";

-- ---------------------------------------------------------------------------
-- quotes
-- Short, attributed lines only. No transcripts or media files.
-- "character" is quoted because CHARACTER is a reserved SQL type name.
-- ---------------------------------------------------------------------------
create table if not exists public.quotes (
  id uuid primary key default gen_random_uuid(),
  quote_text text not null,
  movie_title text not null,
  year integer not null,
  genre text not null,
  decade text not null,
  "character" text not null,
  actor text not null,
  tone_tags text[] not null default '{}',
  difficulty_hint text not null default 'medium'
    check (difficulty_hint in ('easy', 'medium', 'hard', 'extra_hard', 'genius')),
  created_at timestamptz not null default now(),
  constraint quotes_quote_text_length check (char_length(quote_text) <= 180)
);

-- Existing databases created before genre and decade were added.
alter table public.quotes add column if not exists genre text not null default '';
alter table public.quotes add column if not exists decade text not null default '';

create index if not exists quotes_movie_title_idx on public.quotes (movie_title);
create index if not exists quotes_year_idx on public.quotes (year);
create index if not exists quotes_genre_idx on public.quotes (genre);
create index if not exists quotes_decade_idx on public.quotes (decade);

-- ---------------------------------------------------------------------------
-- quizzes + quiz_questions
-- One quiz per UTC date. Each quiz has one question per difficulty.
-- ---------------------------------------------------------------------------
create table if not exists public.quizzes (
  id uuid primary key default gen_random_uuid(),
  date date not null unique,
  created_at timestamptz not null default now()
);

create table if not exists public.quiz_questions (
  id uuid primary key default gen_random_uuid(),
  quiz_id uuid not null references public.quizzes (id) on delete cascade,
  difficulty text not null
    check (difficulty in ('easy', 'medium', 'hard', 'extra_hard', 'genius')),
  question_text text not null,
  correct_answer text not null,
  options jsonb not null,
  quote_id uuid references public.quotes (id) on delete set null,
  unique (quiz_id, difficulty)
);

create index if not exists quiz_questions_quiz_id_idx
  on public.quiz_questions (quiz_id);

-- ---------------------------------------------------------------------------
-- profiles
-- Extends Supabase Auth. A row is created when a user signs up (Phase 2).
-- ---------------------------------------------------------------------------
create table if not exists public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  username text unique,
  streak_count integer not null default 0,
  rank text not null default 'Curious'
    check (rank in ('Curious', 'Regular', 'Scholar', 'Expert')),
  subscription_status text not null default 'free'
    check (subscription_status in ('free', 'paid')),
  created_at timestamptz not null default now()
);

-- ---------------------------------------------------------------------------
-- user_quiz_attempts
-- One completed daily quiz score per user. Guests are not stored yet.
-- ---------------------------------------------------------------------------
create table if not exists public.user_quiz_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  quiz_id uuid not null references public.quizzes (id) on delete cascade,
  score integer not null check (score >= 0),
  completed_at timestamptz not null default now(),
  unique (user_id, quiz_id)
);

-- ---------------------------------------------------------------------------
-- collections + collection_items
-- Private by default. Public collections arrive in Phase 2.
-- ---------------------------------------------------------------------------
create table if not exists public.collections (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  title text not null,
  is_public boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.collection_items (
  id uuid primary key default gen_random_uuid(),
  collection_id uuid not null references public.collections (id) on delete cascade,
  quote_id uuid not null references public.quotes (id) on delete cascade,
  unique (collection_id, quote_id)
);

-- ---------------------------------------------------------------------------
-- Row Level Security
-- Public quote/quiz reads stay open. Personal rows stay owner-only.
-- ---------------------------------------------------------------------------
alter table public.quotes enable row level security;
alter table public.quizzes enable row level security;
alter table public.quiz_questions enable row level security;
alter table public.profiles enable row level security;
alter table public.user_quiz_attempts enable row level security;
alter table public.collections enable row level security;
alter table public.collection_items enable row level security;

create policy "Quotes are readable by everyone"
  on public.quotes for select
  using (true);

create policy "Quizzes are readable by everyone"
  on public.quizzes for select
  using (true);

create policy "Quiz questions are readable by everyone"
  on public.quiz_questions for select
  using (true);

create policy "Profiles are readable by everyone"
  on public.profiles for select
  using (true);

create policy "Users can update their own profile"
  on public.profiles for update
  using (auth.uid() = id)
  with check (auth.uid() = id);

create policy "Users can insert their own profile"
  on public.profiles for insert
  with check (auth.uid() = id);

create policy "Users can read their own quiz attempts"
  on public.user_quiz_attempts for select
  using (auth.uid() = user_id);

create policy "Users can insert their own quiz attempts"
  on public.user_quiz_attempts for insert
  with check (auth.uid() = user_id);

create policy "Owners and public viewers can read collections"
  on public.collections for select
  using (is_public or auth.uid() = user_id);

create policy "Users can insert their own collections"
  on public.collections for insert
  with check (auth.uid() = user_id);

create policy "Users can update their own collections"
  on public.collections for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "Users can delete their own collections"
  on public.collections for delete
  using (auth.uid() = user_id);

create policy "Collection items follow collection visibility"
  on public.collection_items for select
  using (
    exists (
      select 1
      from public.collections
      where collections.id = collection_items.collection_id
        and (collections.is_public or collections.user_id = auth.uid())
    )
  );

create policy "Owners can add items to their collections"
  on public.collection_items for insert
  with check (
    exists (
      select 1
      from public.collections
      where collections.id = collection_items.collection_id
        and collections.user_id = auth.uid()
    )
  );

create policy "Owners can remove items from their collections"
  on public.collection_items for delete
  using (
    exists (
      select 1
      from public.collections
      where collections.id = collection_items.collection_id
        and collections.user_id = auth.uid()
    )
  );
