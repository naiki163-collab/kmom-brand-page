-- 케이맘 문의 테이블
create table if not exists public.inquiries (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  type text not null check (char_length(type) between 1 and 30),
  name text not null check (char_length(name) between 1 and 40),
  contact text not null check (char_length(contact) between 3 and 100),
  message text not null check (char_length(message) between 1 and 2000)
);

alter table public.inquiries enable row level security;

-- 방문자(anon)는 문의를 넣을 수만 있고, 읽거나 수정 또는 삭제는 할 수 없습니다.
drop policy if exists "anon can insert inquiries" on public.inquiries;
create policy "anon can insert inquiries"
  on public.inquiries
  for insert
  to anon
  with check (true);

-- 운영자는 Supabase 대시보드(Table Editor)에서 확인합니다.
