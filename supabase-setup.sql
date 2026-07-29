-- Execute uma vez no Supabase: SQL Editor > New query > Run
create table if not exists public.conciliations (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  period_key text not null,
  period_label text,
  period_display text,
  found_count integer not null default 0,
  missing_count integer not null default 0,
  pending_count integer not null default 0,
  total_count integer not null default 0,
  status text not null default 'em_andamento'
    check (status in ('em_andamento','concluida')),
  payload jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (user_id, period_key)
);

alter table public.conciliations enable row level security;

drop policy if exists "Usuários visualizam suas conciliações" on public.conciliations;
create policy "Usuários visualizam suas conciliações"
on public.conciliations for select
to authenticated
using (auth.uid() = user_id);

drop policy if exists "Usuários criam suas conciliações" on public.conciliations;
create policy "Usuários criam suas conciliações"
on public.conciliations for insert
to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Usuários atualizam suas conciliações" on public.conciliations;
create policy "Usuários atualizam suas conciliações"
on public.conciliations for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "Usuários excluem suas conciliações" on public.conciliations;
create policy "Usuários excluem suas conciliações"
on public.conciliations for delete
to authenticated
using (auth.uid() = user_id);

create index if not exists conciliations_user_updated_idx
on public.conciliations (user_id, updated_at desc);
