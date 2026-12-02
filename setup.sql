-- Ejecutar una vez en Supabase > SQL Editor
create table if not exists public.reads (
  who text not null check (who in ('ricardo','barbie')),
  ch  int  not null check (ch between 1 and 24),
  at  timestamptz not null default now(),
  primary key (who, ch)
);
alter table public.reads enable row level security;
create policy "leer"   on public.reads for select to anon using (true);
create policy "marcar" on public.reads for insert to anon with check (true);
create policy "cambiar" on public.reads for update to anon using (true) with check (true);
create policy "borrar" on public.reads for delete to anon using (true);

grant usage on schema public to anon;
grant select, insert, update, delete on public.reads to anon;
