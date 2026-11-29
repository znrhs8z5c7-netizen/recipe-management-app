-- Supabase SQL Editorで実行してください
create table if not exists public.recipes (
  id uuid primary key default gen_random_uuid(),
  category text not null,
  name text not null,
  ingredients jsonb not null default '[]'::jsonb,
  memo text not null default '',
  photo_data text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.recipes enable row level security;

-- ログイン済みのスタッフ全員に閲覧・登録・編集・削除を許可
create policy "Authenticated staff can read recipes"
on public.recipes for select to authenticated using (true);

create policy "Authenticated staff can insert recipes"
on public.recipes for insert to authenticated with check (true);

create policy "Authenticated staff can update recipes"
on public.recipes for update to authenticated using (true) with check (true);

create policy "Authenticated staff can delete recipes"
on public.recipes for delete to authenticated using (true);
