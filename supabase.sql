-- UWorld Dungeon Duel: shared table, access rights and room-code protection.
-- Safe to run more than once. It never deletes rows.
create table if not exists public.daily_logs (
  room_code   text not null,
  player_name text not null,
  log_date    date not null,
  completed   int  not null check (completed >= 0),
  correct     int  not null check (correct >= 0 and correct <= completed),
  primary key (room_code, player_name, log_date)
);

alter table public.daily_logs enable row level security;

-- The page connects as anon. Give it exactly the four rights it needs.
revoke all on public.daily_logs from anon, authenticated;
grant select, insert, update, delete on public.daily_logs to anon;

drop policy if exists "anon select" on public.daily_logs;
drop policy if exists "anon insert" on public.daily_logs;
drop policy if exists "anon update" on public.daily_logs;
drop policy if exists "anon delete" on public.daily_logs;
drop policy if exists "room select" on public.daily_logs;
drop policy if exists "room insert" on public.daily_logs;
drop policy if exists "room update" on public.daily_logs;
drop policy if exists "room delete" on public.daily_logs;

-- A request only sees or touches rows whose room code it sends in the x-room-code header.
create policy "room select" on public.daily_logs for select to anon
  using (room_code = (nullif(current_setting('request.headers', true), '')::json ->> 'x-room-code'));

create policy "room insert" on public.daily_logs for insert to anon
  with check (
    room_code = (nullif(current_setting('request.headers', true), '')::json ->> 'x-room-code')
    and char_length(room_code) >= 12
    and char_length(player_name) between 1 and 40
    and completed <= 500
    and log_date <= (now() at time zone 'America/New_York')::date
  );

create policy "room update" on public.daily_logs for update to anon
  using (room_code = (nullif(current_setting('request.headers', true), '')::json ->> 'x-room-code'))
  with check (
    room_code = (nullif(current_setting('request.headers', true), '')::json ->> 'x-room-code')
    and char_length(player_name) between 1 and 40
    and completed <= 500
    and log_date <= (now() at time zone 'America/New_York')::date
  );

create policy "room delete" on public.daily_logs for delete to anon
  using (room_code = (nullif(current_setting('request.headers', true), '')::json ->> 'x-room-code'));
