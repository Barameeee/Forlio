# Folio 1.3 Cloud Sync setup

1. Create a Supabase project, run `supabase/folio.sql` in SQL Editor, and verify the table has RLS enabled.
2. In Authentication > Users, create an email/password user (confirmed email). Disable public sign-ups if this app is personal. Do not send passwords to ChatGPT or commit them.
3. Open Folio > Cloud Sync. Enter the project URL and publishable key (or legacy anon key), plus your email/password. Never use a service_role key or secret key.
4. Sign in on each device with the same project and account. Cloud data is isolated by user ID. The local guest data remains unchanged.
5. Export JSON backups from Safari and each Home Screen installation before importing. On the first device, sign in and choose Copy existing Local data. On the next device, wait until the initial sync succeeds; import other local data if necessary. Imported IDs are deduplicated, not equivalent manually-entered transactions. The account's existing entries and month budgets win if IDs or months overlap. Review for duplicates.
6. Sync runs when the app is open, on focus/online, after saves and every 15 seconds. A network failure leaves a local account copy. Concurrent edits use revision checks and three-way merge; same-record conflicts need explicit resolution. No server credentials in this repo. Logout preserves offline account cache; it is not encrypted at rest by Folio. Clear device storage only after backup. No background sync while closed.

Current limitations: integration needs a real configured project and end-to-end test, including two-account RLS isolation, login/refresh, offline/reconnect, and conflict handling.
