-- Zwischenlicht V7: run ONLY on the selected/active Supabase project.
-- No credentials, real user records or existing project changes in this file.
-- Auth users must be created separately; player and viewer have distinct accounts.
begin;
create table public.zw7_saves (
 user_id uuid primary key references auth.users(id) on delete cascade,
 state jsonb not null default '{"done":{},"solved":{},"drafts":{}}'::jsonb,
 revision bigint not null default 0 check (revision >= 0)
);
create table public.zw7_journal (
 user_id uuid primary key references public.zw7_saves(user_id) on delete cascade,
 shared_with uuid references auth.users(id) on delete set null,
 done jsonb not null default '{}'::jsonb,
 solved jsonb not null default '{}'::jsonb,
 started integer[] not null default '{}'::integer[]
);
create index zw7_journal_shared_idx on public.zw7_journal(shared_with);
alter table public.zw7_saves enable row level security;
alter table public.zw7_journal enable row level security;
revoke all on public.zw7_saves,public.zw7_journal from public,anon,authenticated;
grant select,insert,update on public.zw7_saves to authenticated;
grant select,insert,update on public.zw7_journal to authenticated;
create policy zw7_saves_read on public.zw7_saves for select to authenticated using ((select auth.uid())=user_id);
create policy zw7_saves_insert on public.zw7_saves for insert to authenticated with check ((select auth.uid())=user_id);
create policy zw7_saves_update on public.zw7_saves for update to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
create policy zw7_journal_read on public.zw7_journal for select to authenticated using ((select auth.uid())=user_id or (select auth.uid())=shared_with);
create policy zw7_journal_insert on public.zw7_journal for insert to authenticated with check ((select auth.uid())=user_id);
create policy zw7_journal_update on public.zw7_journal for update to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
create function public.zw7_open_day() returns integer language sql stable security invoker set search_path='' as $$
 select greatest(0,least(24,((now() at time zone 'Europe/Berlin')::date-date '2026-12-01')+1))::integer
$$;
revoke all on function public.zw7_open_day() from public,anon,authenticated;
grant execute on function public.zw7_open_day() to authenticated;
-- Gate every persisted snapshot on real server time and chronology.
create function public.zw7_validate_save() returns trigger language plpgsql security invoker set search_path='' as $$
declare d integer; k text; v jsonb; p boolean; gap boolean:=false; cutoff integer:=public.zw7_open_day();
begin
 if jsonb_typeof(new.state) is distinct from 'object' or octet_length(new.state::text)>100000 then raise exception 'Invalid save'; end if;
 if (new.state - array['done','solved','drafts']) <> '{}'::jsonb or jsonb_typeof(new.state->'done') is distinct from 'object' or jsonb_typeof(new.state->'solved') is distinct from 'object' or jsonb_typeof(new.state->'drafts') is distinct from 'object' then raise exception 'Invalid state fields'; end if;
 if tg_op='UPDATE' then
  if new.user_id<>old.user_id or new.revision<>old.revision+1 or not ((new.state->'done') @> (old.state->'done')) or not ((new.state->'solved') @> (old.state->'solved')) then raise exception 'Existing choices and puzzle results are immutable'; end if;
 elsif new.revision<>0 then raise exception 'Initial revision must be zero'; end if;
 for k in select jsonb_object_keys((new.state->'done')||(new.state->'solved')||(new.state->'drafts')) loop
  if k !~ '^(?:[1-9]|1[0-9]|2[0-4])$' then raise exception 'Invalid day'; end if;
 end loop;
 for d in 1..24 loop
  k:=d::text; p:=d=any(array[4,6,8,10,13,15,18,23]);
  if (new.state->'done' ? k) or (new.state->'solved' ? k) or (new.state->'drafts' ? k) then
   if d>cutoff or gap then raise exception 'Day locked'; end if;
  end if;
  if new.state->'solved' ? k then
   if not p or (new.state->'solved'->>k) not in ('solved','assisted') or jsonb_typeof(new.state->'solved'->k)<>'string' then raise exception 'Invalid puzzle result'; end if;
  end if;
  if new.state->'drafts' ? k then
   if not p or (new.state->'solved' ? k) or jsonb_typeof(new.state->'drafts'->k)<>'object' then raise exception 'Invalid puzzle checkpoint'; end if;
  end if;
  if new.state->'done' ? k then
   v:=new.state->'done'->k;
   if v not in ('0'::jsonb,'1'::jsonb) or (p and not (new.state->'solved' ? k)) then raise exception 'Chapter is incomplete'; end if;
  else gap:=true; end if;
 end loop;
 return new;
end $$;
revoke all on function public.zw7_validate_save() from public,anon,authenticated;
create trigger zw7_save_validate before insert or update on public.zw7_saves for each row execute function public.zw7_validate_save();
-- Read-only shared diary. Do not copy puzzle answers, coordinates or raw drafts.
create function public.zw7_update_journal() returns trigger language plpgsql security invoker set search_path='' as $$
begin
 insert into public.zw7_journal(user_id,done,solved,started)
 values(new.user_id,new.state->'done',new.state->'solved',array(select key::integer from jsonb_object_keys(new.state->'drafts') as key order by key::integer))
 on conflict(user_id) do update set done=excluded.done,solved=excluded.solved,started=excluded.started;
 return new;
end $$;
revoke all on function public.zw7_update_journal() from public,anon,authenticated;
create trigger zw7_save_diary after insert or update on public.zw7_saves for each row execute function public.zw7_update_journal();
commit;
