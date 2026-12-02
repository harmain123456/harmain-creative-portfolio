-- Run in Supabase SQL Editor. Create your own admin user in Authentication > Users.
create table if not exists public.projects (id uuid primary key default gen_random_uuid(), title text not null, category text not null, image_url text not null, storage_path text, created_at timestamptz not null default now());
alter table public.projects enable row level security;
create policy "Anyone can view projects" on public.projects for select using (true);
-- Replace this email with the email you use when creating your admin account.
create policy "Admin can insert projects" on public.projects for insert to authenticated with check ((auth.jwt()->>'email') = 'YOUR_ADMIN_EMAIL');
create policy "Admin can delete projects" on public.projects for delete to authenticated using ((auth.jwt()->>'email') = 'YOUR_ADMIN_EMAIL');
insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types) values ('portfolio','portfolio',true,10485760,array['image/png','image/jpeg','image/webp','image/gif']) on conflict (id) do nothing;
create policy "Public portfolio images" on storage.objects for select using (bucket_id='portfolio');
create policy "Admin can upload portfolio images" on storage.objects for insert to authenticated with check (bucket_id='portfolio' and (auth.jwt()->>'email') = 'YOUR_ADMIN_EMAIL');
create policy "Admin can delete portfolio images" on storage.objects for delete to authenticated using (bucket_id='portfolio' and (auth.jwt()->>'email') = 'YOUR_ADMIN_EMAIL');
