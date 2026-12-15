-- একটি ঘরে একাধিক স্বেচ্ছাসেবক-নম্বর থাকতে পারে (যেমন নতুন লাইন দিয়ে আলাদা দুটি নম্বর)।
-- লগইনে তাদের যেকোনো একটি দিলেই মিলবে।
alter table public.applications
  add column if not exists volunteer_mobiles_norm text[] not null default '{}';

update public.applications
   set volunteer_mobiles_norm = array[volunteer_mobile_norm]
 where volunteer_mobile_norm <> '' and volunteer_mobiles_norm = '{}';

create index if not exists applications_vol_mobiles_gin
  on public.applications using gin (volunteer_mobiles_norm);
