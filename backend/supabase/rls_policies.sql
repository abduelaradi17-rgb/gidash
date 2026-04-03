-- Milestone 8/9 security hardening (RLS-oriented)
-- Assumes `users.id` stores Supabase auth uid text.

create or replace function is_admin(_uid text)
returns boolean
language sql
stable
as $$
  select exists (
    select 1
    from users
    where id = _uid and role = 'admin'
  );
$$;

alter table users enable row level security;
alter table seller_profiles enable row level security;
alter table listings enable row level security;
alter table favorites enable row level security;
alter table reports enable row level security;
alter table featured_listings enable row level security;
alter table categories enable row level security;
alter table category_subcategories enable row level security;
alter table cities enable row level security;

-- Public read for discovery tables
create policy if not exists "categories are readable"
on categories for select using (is_active = true);

create policy if not exists "category subcategories are readable"
on category_subcategories for select using (true);

create policy if not exists "cities are readable"
on cities for select using (is_active = true);

create policy if not exists "listings are readable"
on listings for select using (is_active = true);

-- Users: self access only
create policy if not exists "users select own row"
on users for select using (id = auth.uid()::text);

create policy if not exists "users upsert own row"
on users for insert with check (
  id = auth.uid()::text
  and role in ('buyer', 'seller')
);

create policy if not exists "users update own row"
on users for update using (id = auth.uid()::text) with check (
  id = auth.uid()::text
  and role in ('buyer', 'seller')
);

-- Seller profiles: owners can edit, everyone can read
create policy if not exists "seller profiles readable"
on seller_profiles for select using (true);

create policy if not exists "seller profile owner insert"
on seller_profiles for insert with check (
  user_id = auth.uid()::text
  and exists (
    select 1 from users u
    where u.id = auth.uid()::text
  )
);

create policy if not exists "seller profile owner update"
on seller_profiles for update using (user_id = auth.uid()::text) with check (user_id = auth.uid()::text);

-- Listings: only owner write
create policy if not exists "listing owner insert"
on listings for insert with check (
  seller_id = auth.uid()::text
  and exists (
    select 1 from users u
    where u.id = auth.uid()::text
  )
);

create policy if not exists "listing owner update"
on listings for update using (seller_id = auth.uid()::text) with check (seller_id = auth.uid()::text);

create policy if not exists "listing owner delete"
on listings for delete using (seller_id = auth.uid()::text);

-- Favorites: self only
create policy if not exists "favorites self read"
on favorites for select using (user_id = auth.uid()::text);

create policy if not exists "favorites self insert"
on favorites for insert with check (user_id = auth.uid()::text);

create policy if not exists "favorites self delete"
on favorites for delete using (user_id = auth.uid()::text);

-- Reports: users create/read their reports; moderation is moved to server-side functions.
create policy if not exists "reports create self"
on reports for insert with check (reporter_user_id = auth.uid()::text);

create policy if not exists "reports read self or admin"
on reports for select using (
  reporter_user_id = auth.uid()::text
  or is_admin(auth.uid()::text)
);

-- Featured listings: read by all. Writes handled by server-side privileged functions only.
create policy if not exists "featured listings read"
on featured_listings for select using (true);
