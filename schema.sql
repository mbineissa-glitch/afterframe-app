create table public.watch_items (
 user_id uuid not null references auth.users(id) on delete cascade,
 item_id text not null check(char_length(item_id) between 1 and 80),
 meta jsonb not null check(jsonb_typeof(meta)='object'),
 status text not null default 'planned' check(status in ('planned','watching','completed','paused','dropped')),
 rating numeric(3,1) check(rating is null or rating between 0 and 10),
 progress jsonb not null default '{}'::jsonb check(jsonb_typeof(progress)='object'),
 minutes integer not null default 0 check(minutes >= 0),
 created_at timestamptz not null default now(), updated_at timestamptz not null default now(),
 primary key(user_id,item_id)
);
alter table public.watch_items enable row level security;
revoke all on public.watch_items from anon;
grant select,insert,update,delete on public.watch_items to authenticated;
create policy "Read own items" on public.watch_items for select to authenticated using ((select auth.uid())=user_id);
create policy "Insert own items" on public.watch_items for insert to authenticated with check ((select auth.uid())=user_id);
create policy "Update own items" on public.watch_items for update to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
create policy "Delete own items" on public.watch_items for delete to authenticated using ((select auth.uid())=user_id);
create index watch_items_user_updated_idx on public.watch_items(user_id,updated_at desc);
create table public.user_preferences (
 user_id uuid primary key references auth.users(id) on delete cascade,
 settings jsonb not null default '{}'::jsonb check(jsonb_typeof(settings)='object'),
 updated_at timestamptz not null default now()
);
alter table public.user_preferences enable row level security;
revoke all on public.user_preferences from anon;
grant select,insert,update,delete on public.user_preferences to authenticated;
create policy "Read own settings" on public.user_preferences for select to authenticated using ((select auth.uid())=user_id);
create policy "Insert own settings" on public.user_preferences for insert to authenticated with check ((select auth.uid())=user_id);
create policy "Update own settings" on public.user_preferences for update to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
create policy "Delete own settings" on public.user_preferences for delete to authenticated using ((select auth.uid())=user_id);
