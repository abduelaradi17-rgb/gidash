# Gidash MVP (Libya Marketplace)

## 1) Product restatement (brief)
Gidash is an Arabic-first mobile marketplace for Libya, initially focused on **Tripoli** and **Benghazi**. Buyers browse listings, save favorites, and contact sellers via WhatsApp. Sellers can create and manage listings and expose a shop profile. Admins have a basic moderation/operations view.

## 2) Proposed architecture
- **Client:** Flutter app (Android/iOS), RTL-ready, Arabic-first UI.
- **State management:** lightweight `ChangeNotifier` + `InheritedNotifier` for MVP speed.
- **Navigation:** named routes (`Navigator`) with feature-first screens.
- **Backend (planned):** Supabase/Firebase style BaaS for auth, listings, favorites, and profiles.
- **Media storage (planned):** object storage bucket for listing images.
- **Admin (planned):** simple web/admin panel later, backed by same data model.

### Architecture layers
1. `core/` — theme, localization, app shell, constants.
2. `features/` — auth, home feed, listing, favorites, profile.
3. `data/` — models + repositories (mock now, remote later).
4. `services/` — integrations (WhatsApp launcher, auth provider, storage).

## 3) Folder structure
```
lib/
  main.dart
  src/
    app.dart
    core/
      routing/app_routes.dart
      theme/app_theme.dart
      localization/app_localization.dart
    data/
      models/
        city.dart
        user.dart
        listing.dart
      repositories/
        auth_repository.dart
        listing_repository.dart
    features/
      auth/presentation/auth_screen.dart
      home/presentation/home_feed_screen.dart
      common/widgets/gidash_bottom_nav.dart
    services/
      whatsapp_service.dart
```

## 4) Data models (MVP)
- **User**
  - `id`, `displayName`, `phoneNumber`, `city`, `isSeller`, `avatarUrl`
- **Listing**
  - `id`, `title`, `description`, `price`, `city`, `category`, `imageUrls`, `sellerId`, `createdAt`, `isFavorite`
- **ShopProfile** (phase 2+)
  - `id`, `ownerId`, `shopName`, `bio`, `logoUrl`, `rating`
- **Favorite**
  - `id`, `userId`, `listingId`, `createdAt`

## 5) Milestones
1. **Milestone 1 (implemented now):** project foundation, Arabic/RTL setup, app shell, mock auth, and basic home feed.
2. Milestone 2: listing creation flow + my listings.
3. Milestone 3: listing detail + favorites + WhatsApp contact.
4. Milestone 4: seller/shop profile.
5. Milestone 5: basic admin plan + moderation queues.

## Milestone 1 scope delivered
- Flutter project skeleton files.
- Arabic-first app theme and localization helper.
- RTL-friendly app wrapper.
- Mock auth flow (phone + OTP placeholder).
- Home feed showing Tripoli/Benghazi sample listings.


## Future roadmap (AI WhatsApp commerce layer)
- **Seller listing through WhatsApp (future):** allow sellers to publish/edit listings using guided WhatsApp conversations.
- **Buyer search through WhatsApp (future):** let buyers search marketplace inventory via natural-language WhatsApp messages.
- **Image-based search through WhatsApp (future):** support searching by sending product photos (planned for a later phase).

> Note: This AI WhatsApp commerce layer is roadmap-only for now and is **not implemented** in the current MVP milestones.


## Supabase runtime (Milestone 7)
Use these dart defines to enable Supabase backend instead of mock mode:
- `--dart-define=USE_SUPABASE=true`
- `--dart-define=SUPABASE_URL=...`
- `--dart-define=SUPABASE_ANON_KEY=...`


Example run command:
```bash
flutter run \
  --dart-define=USE_SUPABASE=true \
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT_REF.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=YOUR_SUPABASE_ANON_KEY
```


## Supabase security (Milestone 8)
- Apply `backend/supabase/schema.sql`
- Apply `backend/supabase/seed.sql`
- Apply `backend/supabase/rls_policies.sql`
- Ensure app users authenticate with Supabase before write operations.
- Map app identity directly to Supabase session identity:
  - `users.id = auth.uid()::text`
  - `listings.seller_id = auth.uid()::text` for owner-created listings
  - `favorites.user_id = auth.uid()::text` for self-only favorites
- Never allow role escalation from client writes:
  - client upserts only `buyer`/`seller`
  - `admin` should be assigned only through privileged backend tooling
- Keep RLS enabled on user-owned tables (`users`, `seller_profiles`, `listings`, `favorites`, `reports`).
- Validate unauthorized handling in app flows (actions should fail safely when session user != record owner).


## Supabase privileged admin functions (Milestone 9)
Deploy Edge Functions for admin-only actions:
- `supabase/functions/admin-summary`
- `supabase/functions/admin-set-featured`
- `supabase/functions/admin-moderate-report`

Security behavior:
- Flutter client calls these functions with user JWT only (no service-role in app).
- Each function validates authenticated caller and verifies `users.role = 'admin'`.
- Privileged mutations/aggregations run server-side with service-role key only.
- Unauthorized requests return safe `401/403` responses.

Required function secrets:
- `SUPABASE_URL`
- `SUPABASE_ANON_KEY`
- `SUPABASE_SERVICE_ROLE_KEY` (server-side only, never in Flutter client)
