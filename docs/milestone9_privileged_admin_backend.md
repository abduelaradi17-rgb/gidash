# Milestone 9 — Privileged Admin Backend Handling

## 1) Unsafe operations in client (before this milestone)
- Direct admin summary aggregation queries from client.
- Direct featured listing mutations from client.
- Direct report moderation updates from client.

## 2) Recommended backend approach
- Use Supabase Edge Functions for privileged admin actions.
- Keep Flutter client on anon/session key only.
- Use service-role key only inside Edge Functions (server-side env).

## 3) Required role checks
- Request must contain valid Supabase session JWT.
- Caller must map to `users.role = 'admin'`.
- Otherwise reject with 401/403.

## 4) Admin actions moved in this milestone
- Admin summary retrieval -> `admin-summary` function.
- Featured listing management -> `admin-set-featured` function.
- Report moderation -> `admin-moderate-report` function.

## 5) What remains scaffolded after this milestone
- Full admin workflow UI/queues.
- Advanced moderation automation/escalation.
- Deep audit dashboards and analytics.

## 6) Local/dev setup notes
- Deploy the three edge functions before testing admin features:
  - `supabase functions deploy admin-summary`
  - `supabase functions deploy admin-set-featured`
  - `supabase functions deploy admin-moderate-report`
- Configure secrets for each function:
  - `SUPABASE_URL`
  - `SUPABASE_ANON_KEY`
  - `SUPABASE_SERVICE_ROLE_KEY`
- Ensure the test admin user exists in `users` with `role='admin'`.
