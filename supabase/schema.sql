-- Movie Quote Finder — Supabase schema
-- Run this in the Supabase SQL editor.
-- Search and the daily quiz still use the sample quote library.
-- Phase 2 uses Auth, profiles, collections, and quiz progress when the
-- project URL and anon key are configured.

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
  quote_id uuid references public.quotes (id) on delete cascade,
  -- Sample-library id, such as "force". The site saves this even when the
  -- quotes table has not been seeded, because sample ids are not UUIDs.
  quote_key text,
  unique (collection_id, quote_id)
);

-- Existing databases created before sample quote keys were added.
alter table public.collection_items add column if not exists quote_key text;
alter table public.collection_items alter column quote_id drop not null;

create unique index if not exists collection_items_collection_quote_key_idx
  on public.collection_items (collection_id, quote_key)
  where quote_key is not null;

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

-- ---------------------------------------------------------------------------
-- Phase 2: difficulty mastery, profile creation, and daily quiz recording
-- ---------------------------------------------------------------------------
create table if not exists public.user_difficulty_mastery (
  user_id uuid not null references public.profiles (id) on delete cascade,
  difficulty text not null
    check (difficulty in ('easy', 'medium', 'hard', 'extra_hard', 'genius')),
  times_completed integer not null default 0 check (times_completed >= 0),
  times_correct integer not null default 0 check (times_correct >= 0),
  last_completed_at timestamptz not null default now(),
  primary key (user_id, difficulty)
);

alter table public.user_difficulty_mastery enable row level security;

drop policy if exists "Users can read their own difficulty mastery" on public.user_difficulty_mastery;
create policy "Users can read their own difficulty mastery"
  on public.user_difficulty_mastery for select
  using (auth.uid() = user_id);

drop policy if exists "Users can insert their own difficulty mastery" on public.user_difficulty_mastery;
create policy "Users can insert their own difficulty mastery"
  on public.user_difficulty_mastery for insert
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own difficulty mastery" on public.user_difficulty_mastery;
create policy "Users can update their own difficulty mastery"
  on public.user_difficulty_mastery for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- Create a profile row when someone signs up.
-- Accounts are identified by email. Existing username values are left unchanged.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (id)
  values (new.id)
  on conflict (id) do nothing;

  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- Record one finished daily quiz, then refresh streak, mastery, and rank.
create or replace function public.record_daily_quiz(
  p_date date,
  p_score integer,
  p_completed text[],
  p_correct text[]
)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  current_user_id uuid := auth.uid();
  quiz_row_id uuid;
  completed_level text;
  quiz_total integer;
  mastery_total integer;
  correct_total integer;
  latest_date date;
  streak integer := 0;
  cursor_date date;
  next_rank text := 'Curious';
begin
  if current_user_id is null then
    raise exception 'Sign in to save quiz progress.';
  end if;

  if p_score < 0 or p_score > 5 then
    raise exception 'Score must be between 0 and 5.';
  end if;

  insert into public.profiles (id)
  values (current_user_id)
  on conflict (id) do nothing;

  insert into public.quizzes (date)
  values (p_date)
  on conflict (date) do nothing;

  select id into quiz_row_id from public.quizzes where date = p_date;

  insert into public.user_quiz_attempts (user_id, quiz_id, score)
  values (current_user_id, quiz_row_id, p_score)
  on conflict (user_id, quiz_id) do nothing;

  -- Only the first finish of a given daily quiz updates mastery.
  if found then
    foreach completed_level in array p_completed loop
      insert into public.user_difficulty_mastery (
        user_id, difficulty, times_completed, times_correct, last_completed_at
      )
      values (
        current_user_id,
        completed_level,
        1,
        case when completed_level = any (p_correct) then 1 else 0 end,
        now()
      )
      on conflict (user_id, difficulty) do update
      set times_completed = public.user_difficulty_mastery.times_completed + 1,
          times_correct = public.user_difficulty_mastery.times_correct
            + case when completed_level = any (p_correct) then 1 else 0 end,
          last_completed_at = now();
    end loop;
  end if;

  select count(*) into quiz_total
  from public.user_quiz_attempts
  where user_id = current_user_id;

  select count(*) into mastery_total
  from public.user_difficulty_mastery
  where user_id = current_user_id and times_completed > 0;

  select coalesce(sum(times_correct), 0) into correct_total
  from public.user_difficulty_mastery
  where user_id = current_user_id;

  select max(quizzes.date) into latest_date
  from public.user_quiz_attempts
  join public.quizzes on quizzes.id = user_quiz_attempts.quiz_id
  where user_quiz_attempts.user_id = current_user_id;

  if latest_date is not null and latest_date >= (timezone('utc', now()))::date - 1 then
    cursor_date := latest_date;
    loop
      exit when not exists (
        select 1
        from public.user_quiz_attempts
        join public.quizzes on quizzes.id = user_quiz_attempts.quiz_id
        where user_quiz_attempts.user_id = current_user_id
          and quizzes.date = cursor_date
      );
      streak := streak + 1;
      cursor_date := cursor_date - 1;
    end loop;
  end if;

  if quiz_total >= 1 then
    next_rank := 'Regular';
  end if;
  if quiz_total >= 3 and mastery_total >= 5 then
    next_rank := 'Scholar';
  end if;
  if streak >= 7 and mastery_total >= 5 and correct_total >= 10 then
    next_rank := 'Expert';
  end if;

  update public.profiles
  set streak_count = streak,
      rank = next_rank
  where id = current_user_id;
end;
$$;

revoke all on function public.record_daily_quiz(date, integer, text[], text[]) from public;
grant execute on function public.record_daily_quiz(date, integer, text[], text[]) to authenticated;

-- ---------------------------------------------------------------------------
-- Phase 3: daily situation-search usage for signed-in users
-- Guests are counted with a cookie until they create an account.
-- ---------------------------------------------------------------------------
create table if not exists public.situation_search_usage (
  user_id uuid not null references public.profiles (id) on delete cascade,
  day date not null,
  search_count integer not null default 0 check (search_count >= 0),
  primary key (user_id, day)
);

alter table public.situation_search_usage enable row level security;

drop policy if exists "Users can read their own situation usage" on public.situation_search_usage;
create policy "Users can read their own situation usage"
  on public.situation_search_usage for select
  using (auth.uid() = user_id);

drop policy if exists "Users can insert their own situation usage" on public.situation_search_usage;
create policy "Users can insert their own situation usage"
  on public.situation_search_usage for insert
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own situation usage" on public.situation_search_usage;
create policy "Users can update their own situation usage"
  on public.situation_search_usage for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
