-- Logistics Desk: chạy toàn bộ SQL này trong Supabase SQL Editor
create table if not exists public.logistics_records (
  id uuid primary key default gen_random_uuid(),
  module text not null check (module in ('containers','drivers','warehouses','inventory','dispatch','unloads','cutoffs')),
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.logistics_records enable row level security;

-- Chỉ người dùng đã đăng nhập mới được xem/thêm/sửa/xóa.
drop policy if exists "authenticated users can read logistics" on public.logistics_records;
create policy "authenticated users can read logistics"
on public.logistics_records for select to authenticated using (true);

drop policy if exists "authenticated users can insert logistics" on public.logistics_records;
create policy "authenticated users can insert logistics"
on public.logistics_records for insert to authenticated with check (true);

drop policy if exists "authenticated users can update logistics" on public.logistics_records;
create policy "authenticated users can update logistics"
on public.logistics_records for update to authenticated using (true) with check (true);

drop policy if exists "authenticated users can delete logistics" on public.logistics_records;
create policy "authenticated users can delete logistics"
on public.logistics_records for delete to authenticated using (true);

create index if not exists logistics_records_module_idx on public.logistics_records(module);
create index if not exists logistics_records_created_at_idx on public.logistics_records(created_at desc);

-- Bật realtime để các máy đang mở website nhận thay đổi của nhau.
do $$
begin
  alter publication supabase_realtime add table public.logistics_records;
exception when duplicate_object then null;
end $$;
