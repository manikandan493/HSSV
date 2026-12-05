create table if not exists public.hssv_admin_users (
  user_id uuid primary key references auth.users (id) on delete cascade,
  created_at timestamptz not null default now()
);

alter table public.hssv_admin_users enable row level security;

revoke all on table public.hssv_admin_users from anon, authenticated;
grant select on table public.hssv_admin_users to authenticated;

drop policy if exists "Admins can verify their own access" on public.hssv_admin_users;
create policy "Admins can verify their own access"
  on public.hssv_admin_users
  for select
  to authenticated
  using (user_id = (select auth.uid()));

-- Create the administrator as a Supabase Auth user first. Then, in the SQL
-- editor, replace the address below and run this insert to grant dashboard access:
-- insert into public.hssv_admin_users (user_id)
-- select id from auth.users where lower(email) = lower('ADMIN_EMAIL_HERE')
-- on conflict (user_id) do nothing;
