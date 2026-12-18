-- Lange nødder: fælles top 30-tavle
-- Kør hele filen én gang i Supabase: SQL Editor > New query > indsæt > Run.

create table if not exists public.ln_wins (
  id         bigint generated always as identity primary key,
  name       text not null check (char_length(btrim(name)) between 1 and 24),
  song       text not null check (song in ('Jingle Bells', 'Ode til glæden', 'Skalaen op og ned')),
  created_at timestamptz not null default now()
);

-- Spillet må kun tilføje nye fejlfrie runder – ikke læse, rette eller slette rækker direkte.
alter table public.ln_wins enable row level security;
revoke all on public.ln_wins from anon, authenticated;
grant insert (name, song) on public.ln_wins to anon, authenticated;
drop policy if exists "alle kan tilføje en sejr" on public.ln_wins;
create policy "alle kan tilføje en sejr" on public.ln_wins
  for insert to anon, authenticated with check (true);

-- Top 30: antal fejlfrie sange pr. navn (store/små bogstaver tæller som samme navn).
create or replace view public.ln_top30 as
select (array_agg(btrim(name) order by created_at desc))[1] as name,
       count(*)::int as wins,
       min(created_at) as first_win
from public.ln_wins
group by lower(btrim(name))
order by wins desc, first_win asc
limit 30;

-- Samlet antal fejlfrie sange.
create or replace view public.ln_stats as
select count(*)::int as total from public.ln_wins;

grant select on public.ln_top30, public.ln_stats to anon, authenticated;
