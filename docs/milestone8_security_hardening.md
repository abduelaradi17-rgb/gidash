# Milestone 8 — Identity + RLS Hardening

## 1) Identity mapping approach
- App user identity is mapped to Supabase auth session identity (`auth.uid()`).
- `users.id` stores the same Supabase auth user id as text.
- Client never writes another user id for user-owned records (`seller_id`, `user_id`, `reporter_user_id`).
- Unauthorized actions return app-level `BackendUnauthorizedException` to prevent silent unsafe fallbacks.

## 2) Required RLS policies
Defined in `backend/supabase/rls_policies.sql` for:
- users (self read/write)
- seller_profiles (owner write, public read)
- listings (owner write, public read active)
- favorites (self-only)
- reports (self create/read + admin read/update)
- featured listings (admin write)
- categories/cities/subcategories (public read active)

## 3) Role model
- buyer
- seller
- admin
- business/shop is represented by seller profile account type (individual/business), not a separate auth role.
- Client can create/update only `buyer`/`seller` profile role values.
- `admin` assignment remains privileged and out of client control.

## 4) Data access by role
- buyer: read active listings/categories/cities, manage own favorites, submit/read own reports.
- seller: buyer permissions + create/update/delete own listings + own profile edits.
- admin: moderation/report/featured actions through privileged role checks (RLS + server-side policies).

## 5) Still unsafe/incomplete after Milestone 8
- Admin operations are scaffolded and must stay behind privileged server pathways (Edge Functions in next milestone).
- Anonymous auth login is temporary for MVP and should evolve to verified auth (phone OTP/email/social) in production.
- Additional auditing, rate-limits, and anti-abuse controls are not yet implemented.
