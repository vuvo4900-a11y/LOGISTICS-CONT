-- Logistics Desk: chạy toàn bộ trong Supabase SQL Editor (chạy lại nhiều lần được)
begin;

create table if not exists public.logistics_records (
  id uuid primary key default gen_random_uuid(),
  module text not null,
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Danh sách module hợp lệ (có 'bookings')
alter table public.logistics_records
  drop constraint if exists logistics_records_module_check;
alter table public.logistics_records
  add constraint logistics_records_module_check
  check (module in ('bookings','containers','drivers','dispatch','unloads',
                    'warehouses','inventory','cutoffs'));

-- Bảo mật: chỉ người đã đăng nhập được xem/thêm/sửa/xóa
alter table public.logistics_records enable row level security;
revoke all on public.logistics_records from anon;
grant select, insert, update, delete on public.logistics_records to authenticated;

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

-- Index
create index if not exists logistics_records_module_idx
  on public.logistics_records(module);
create index if not exists logistics_records_created_at_idx
  on public.logistics_records(created_at desc);

-- Tự cập nhật updated_at khi sửa
create or replace function public.set_updated_at()
returns trigger language plpgsql set search_path = '' as $$
begin
  new.updated_at = now();
  return new;
end $$;

drop trigger if exists logistics_records_updated_at on public.logistics_records;
create trigger logistics_records_updated_at
before update on public.logistics_records
for each row execute function public.set_updated_at();

-- Bật realtime
do $$
begin
  alter publication supabase_realtime add table public.logistics_records;
exception when duplicate_object then null;
end $$;

commit;

-- Kiểm tra: nên có đúng 4 policy, đều là {authenticated}
select policyname, roles, cmd
from pg_policies
where schemaname = 'public' and tablename = 'logistics_records';
