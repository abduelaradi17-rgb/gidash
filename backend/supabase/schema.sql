-- Gidash MVP schema foundation (Milestone 6)

create table if not exists users (
  -- Must match Supabase auth.users.id (auth.uid()).
  id text primary key,
  display_name text not null,
  phone_number text not null unique,
  city_id text not null,
  role text not null check (role in ('buyer', 'seller', 'admin')),
  role text not null default 'buyer' check (role in ('buyer', 'seller', 'admin')),
  created_at timestamptz not null default now()
);

create table if not exists seller_profiles (
  user_id text primary key references users(id) on delete cascade,
  account_type text not null check (account_type in ('individual', 'business')),
  whatsapp_number text not null,
  profile_image_placeholder text,
  shop_name text,
  shop_description text,
  cover_image_placeholder text,
  updated_at timestamptz not null default now()
);

create table if not exists categories (
  id text primary key,
  name_ar text not null,
  is_active boolean not null default true
);

create table if not exists category_subcategories (
  id bigserial primary key,
  category_id text not null references categories(id) on delete cascade,
  name_ar text not null
);

create table if not exists cities (
  id text primary key,
  name_ar text not null,
  is_active boolean not null default true
);

create table if not exists listings (
  id text primary key,
  seller_id text not null references users(id) on delete cascade,
  title text not null,
  description text not null,
  category_id text not null references categories(id),
  subcategory text not null,
  city_id text not null references cities(id),
  area text,
  price numeric(12,2) not null,
  negotiable boolean not null default false,
  condition text not null check (condition in ('newItem', 'used')),
  contact_preference text not null check (contact_preference in ('whatsappOnly', 'inAppOnly', 'both')),
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists listing_images (
  id bigserial primary key,
  listing_id text not null references listings(id) on delete cascade,
  placeholder_key text not null
);

create table if not exists favorites (
  id bigserial primary key,
  user_id text not null references users(id) on delete cascade,
  listing_id text not null references listings(id) on delete cascade,
  created_at timestamptz not null default now(),
  unique (user_id, listing_id)
);

create table if not exists reports (
  id text primary key,
  listing_id text not null references listings(id) on delete cascade,
  reporter_user_id text not null references users(id) on delete cascade,
  reason text not null,
  status text not null default 'open' check (status in ('open', 'reviewed', 'closed')),
  created_at timestamptz not null default now()
);

create table if not exists featured_listings (
  listing_id text primary key references listings(id) on delete cascade,
  rank int not null,
  starts_at timestamptz not null,
  ends_at timestamptz not null
);

create table if not exists admin_actions (
  id bigserial primary key,
  admin_user_id text not null references users(id),
  action_type text not null,
  target_type text not null,
  target_id text not null,
  note text,
  created_at timestamptz not null default now()
);
