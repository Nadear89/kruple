-- ของฝากขาย: เพิ่ม 2 คอลัมน์ในตารางอะไหล่ (รันครั้งเดียว)
alter table public.parts add column if not exists consign text;
alter table public.parts add column if not exists consign_paid integer not null default 0;
notify pgrst, 'reload schema';
