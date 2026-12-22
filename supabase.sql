create table public.map_editors(user_id uuid primary key references auth.users(id) on delete cascade);
create table public.map_state(id integer primary key check(id=1), revision bigint not null default 0, payload jsonb not null default '{"data":{},"merges":{}}');
insert into public.map_state(id) values(1);
alter table public.map_state enable row level security;
alter table public.map_editors enable row level security;
create policy "read own membership" on public.map_editors for select to authenticated using (user_id=auth.uid());
create policy "public map" on public.map_state for select to anon,authenticated using(true);
create policy "authorized editors" on public.map_state for update to authenticated using(exists(select 1 from public.map_editors where user_id=auth.uid())) with check(exists(select 1 from public.map_editors where user_id=auth.uid()));
create function public.check_map_revision() returns trigger language plpgsql as $$ begin if new.revision <> old.revision+1 then raise exception 'Conflito de versão'; end if; return new; end; $$;
create trigger map_revision before update on public.map_state for each row execute function public.check_map_revision();
alter publication supabase_realtime add table public.map_state;
-- Após criar cada usuário no painel Authentication, autorize seu UUID:
-- insert into public.map_editors(user_id) values ('UUID-DO-USUARIO');
