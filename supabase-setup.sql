-- รันใน Supabase > SQL Editor
create table if not exists public.lessons (
  id text primary key,
  year integer not null,
  day text not null,
  subject text not null,
  start text not null,
  "end" text not null,
  teacher text default '',
  room text default '',
  note text default ''
);

create table if not exists public.activities (
  id text primary key,
  name text not null,
  date text default '',
  time text default '',
  place text default '',
  owner text default '',
  detail text default '',
  created_at timestamptz not null default now()
);

alter table public.lessons enable row level security;
alter table public.activities enable row level security;

-- ตัวอย่างนี้เปิดอ่านและเขียนให้ทุกคนที่เข้าเว็บได้ เพื่อให้ใช้ได้ทันทีโดยไม่ต้องล็อกอิน
-- ข้อควรระวัง: ผู้เข้าชมทุกคนสามารถเพิ่ม แก้ไข และลบข้อมูลได้
drop policy if exists "public read lessons" on public.lessons;
drop policy if exists "public write lessons" on public.lessons;
drop policy if exists "public read activities" on public.activities;
drop policy if exists "public write activities" on public.activities;

create policy "public read lessons" on public.lessons
for select to anon, authenticated using (true);
create policy "public write lessons" on public.lessons
for all to anon, authenticated using (true) with check (true);

create policy "public read activities" on public.activities
for select to anon, authenticated using (true);
create policy "public write activities" on public.activities
for all to anon, authenticated using (true) with check (true);

-- เปิด Realtime ให้ทั้งสองตาราง
do $$
begin
  alter publication supabase_realtime add table public.lessons;
exception when duplicate_object then null;
end $$;

do $$
begin
  alter publication supabase_realtime add table public.activities;
exception when duplicate_object then null;
end $$;
