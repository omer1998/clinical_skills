-- Initial Supabase schema for Clinical Skills Learning & Assessment App.
-- Supports:
-- 1. User profiles with student / staff / admin roles (RLS-enforced).
-- 2. Versioned per-system educational content bundles (jsonb).
-- 3. Public-read / staff-write Storage bucket for clinical illustrations & videos.

-- ---------------------------------------------------------------------------
-- 1. User profiles & role helper
-- ---------------------------------------------------------------------------
create table if not exists public.user_profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  email text not null default '',
  display_name text not null default '',
  role text not null default 'student'
    check (role in ('student', 'staff', 'admin')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.user_profiles enable row level security;

create or replace function public.is_staff()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.user_profiles
    where id = auth.uid()
      and role in ('staff', 'admin')
  );
$$;

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.user_profiles (id, email, display_name, role)
  values (
    new.id,
    coalesce(new.email, ''),
    coalesce(new.raw_user_meta_data ->> 'display_name', split_part(coalesce(new.email, ''), '@', 1)),
    'student'
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- Users can read their own profile; staff/admin can read all profiles.
create policy "Users read own profile"
  on public.user_profiles
  for select
  using (auth.uid() = id or public.is_staff());

-- Users can update their own display_name, but cannot change their own role.
create policy "Users update own display name"
  on public.user_profiles
  for update
  using (auth.uid() = id)
  with check (
    auth.uid() = id
    and role = (select role from public.user_profiles where id = auth.uid())
  );

-- ---------------------------------------------------------------------------
-- 2. Versioned educational content bundles
-- ---------------------------------------------------------------------------
create table if not exists public.content_bundles (
  id text primary key,
  system_id text not null unique,
  version integer not null default 1 check (version >= 1),
  review_status text not null default 'pendingClinicalReview'
    check (review_status in ('draft', 'pendingClinicalReview', 'approved')),
  payload jsonb not null,
  updated_at timestamptz not null default now(),
  updated_by uuid references auth.users (id) on delete set null
);

alter table public.content_bundles enable row level security;

-- Public read so offline-first student apps can sync without mandatory login.
create policy "Public read content bundles"
  on public.content_bundles
  for select
  using (true);

-- Staff/admin only write access.
create policy "Staff insert content bundles"
  on public.content_bundles
  for insert
  with check (public.is_staff());

create policy "Staff update content bundles"
  on public.content_bundles
  for update
  using (public.is_staff())
  with check (public.is_staff());

create policy "Staff delete content bundles"
  on public.content_bundles
  for delete
  using (public.is_staff());

-- ---------------------------------------------------------------------------
-- 3. Storage bucket for clinical illustrations & demonstration videos
-- ---------------------------------------------------------------------------
insert into storage.buckets (id, name, public)
values ('clinical-media', 'clinical-media', true)
on conflict (id) do nothing;

create policy "Public read clinical media"
  on storage.objects
  for select
  using (bucket_id = 'clinical-media');

create policy "Staff upload clinical media"
  on storage.objects
  for insert
  with check (bucket_id = 'clinical-media' and public.is_staff());

create policy "Staff update clinical media"
  on storage.objects
  for update
  using (bucket_id = 'clinical-media' and public.is_staff())
  with check (bucket_id = 'clinical-media' and public.is_staff());

create policy "Staff delete clinical media"
  on storage.objects
  for delete
  using (bucket_id = 'clinical-media' and public.is_staff());
