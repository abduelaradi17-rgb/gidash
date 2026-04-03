# Milestone 6 — Backend/Admin Foundation Plan (MVP)

## 1) Recommended backend approach for MVP
**Supabase** is recommended for fastest clean MVP delivery:
- Managed Postgres + Auth + Storage + Edge Functions in one stack.
- Fast schema iteration with SQL migrations.
- Works well with Flutter and Arabic-first apps.
- Easy to keep local mock mode during transition.

## 2) Recommended database structure
Core tables (MVP):
- `users`
- `seller_profiles`
- `listings`
- `favorites`
- `reports`
- `categories`
- `cities`
- `featured_listings`
- `admin_actions` (lightweight audit scaffold)

## 3) User roles
- `buyer`
- `seller`
- `admin`

## 4) Core entities/models
- User
- SellerProfile (supports individual + business/shop)
- Listing
- Favorite
- Report
- Category
- City
- FeaturedListing

## 5) Admin dashboard structure (MVP)
- Overview cards: users, listings, open reports, featured.
- Quick actions scaffold:
  - feature/unfeature listing
  - review reports
  - activate/deactivate category/city

## 6) API/service structure
- `MarketplaceBackend` interface in app layer.
- `MockMarketplaceBackend` for local mode.
- future `SupabaseMarketplaceBackend` adapter implementing same interface.

## 7) Local/mock now vs backend first
Backend first:
- users, seller profiles, listings, favorites, reports, categories, cities, featured listings.
Keep local/mock for now:
- moderation workflow details
- deep analytics
- ratings/reviews
- full chat
- payments/delivery
- AI WhatsApp layer (future roadmap only)
