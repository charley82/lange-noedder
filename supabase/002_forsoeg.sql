-- Lange nødder: anonym tæller for forsøg, fejlfrie og fejlede.
-- Kør én gang i Supabase: SQL Editor > New query > indsæt > Run.

create table if not exists public.ln_attempts (
  id         bigint generated always as identity primary key,
  song       text not null check (song in ('Jingle Bells', 'Ode til glæden', 'Skalaen op og ned')),
  ok         boolean not null,
  created_at timestamptz not null default now()
);

alter table public.ln_attempts enable row level security;
revoke all on public.ln_attempts from anon, authenticated;
grant insert (song, ok) on public.ln_attempts to anon, authenticated;
drop policy if exists "alle kan tilføje et forsøg" on public.ln_attempts;
create policy "alle kan tilføje et forsøg" on public.ln_attempts
  for insert to anon, authenticated with check (true);

create or replace view public.ln_counts as
select count(*)::int as attempts,
       (count(*) filter (where ok))::int as ok
from public.ln_attempts;

grant select on public.ln_counts to anon, authenticated;
