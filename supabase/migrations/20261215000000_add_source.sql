-- কোন Kobo ফর্ম (asset) থেকে আবেদনটি এসেছে। একাধিক ফর্ম থাকলে মোছার কাজ ফর্ম ধরে ধরে করার জন্য।
alter table public.applications add column if not exists source text;

-- আগের সব সারি: Kobo যে ফর্মের কোড পাঠিয়েছিল সেটাই
update public.applications
   set source = raw->>'_xform_id_string'
 where source is null;

create index if not exists applications_source_idx on public.applications (source, synced_at);
