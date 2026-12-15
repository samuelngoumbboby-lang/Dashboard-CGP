-- Private Wealth : table de synchro, une ligne par utilisateur.
-- À coller dans Supabase > SQL Editor, puis "Run".

create table if not exists public.wealth_state (
  user_id    uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);

-- Sécurité par ligne : chacun ne voit et ne modifie que sa propre ligne.
alter table public.wealth_state enable row level security;

drop policy if exists "lecture perso" on public.wealth_state;
drop policy if exists "ajout perso"   on public.wealth_state;
drop policy if exists "modif perso"   on public.wealth_state;

create policy "lecture perso" on public.wealth_state
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "ajout perso" on public.wealth_state
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "modif perso" on public.wealth_state
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

-- Aucun accès sans connexion.
revoke all on public.wealth_state from anon;
grant select, insert, update on public.wealth_state to authenticated;
