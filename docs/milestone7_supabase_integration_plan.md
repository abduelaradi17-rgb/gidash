# Milestone 7 — Supabase Runtime Integration Plan

## 1) Exact integration approach
- Keep `MarketplaceBackend` as the stable interface.
- Add `SupabaseMarketplaceBackend` implementing the interface.
- Select backend at runtime in `BackendClient`:
  - Supabase when env is configured.
  - Mock backend fallback when env is absent.
- Keep existing UI flows unchanged by syncing Supabase data into existing repositories (`ListingRepository`).

## 2) Required environment/config variables
Set at Flutter run/build time:
- `--dart-define=USE_SUPABASE=true`
- `--dart-define=SUPABASE_URL=...`
- `--dart-define=SUPABASE_ANON_KEY=...`

## 3) Transition from mock abstraction to Supabase
- `MarketplaceBackend` now has read + minimal write methods (`upsertUser`, `createListing`, `setFavorite`).
- `AuthRepository` upserts user after login.
- `ListingRepository` mirrors listing creation/favorite toggles to backend.
- `BackendSyncService` hydrates listing/seller state from backend at app startup.

## 4) Entities connected in Milestone 7
- users
- seller/shop profiles
- listings
- favorites
- categories
- cities

## 5) What remains mocked/scaffolded after Milestone 7
- reports admin workflows (basic structure only)
- featured listings admin operations (basic structure only)
- full moderation/rating/review/chat flows
- AI WhatsApp runtime
