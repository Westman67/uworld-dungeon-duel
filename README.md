# UWorld Dungeon Duel

Two player Dungeon Crawler Carl themed tracker for Chris and Tasha. https://westman67.github.io/uworld-dungeon-duel/

## Rules
- 20 UWorld questions a day. 5 keeps the streak but is not a full day.
- Five full days in a Sunday to Saturday week earns the loot box (Christopher: one merch pick under $75).
- Every 100 total questions is a new level and one dungeon floor down.
- Never miss twice. A missed day is never doubled.
- Dates use America/New_York. Future dates are blocked.

## Join
1. Open the page, then Settings and sync.
2. Enter the shared room code and press Connect. Pick your name in the log form.

## Sync and security
Scores live in the `daily_logs` table in Supabase. The publishable key in the page is public by design. Row level security returns only the rows whose room code is sent with the request, so the room code is the shared secret. Never commit it. Database setup is in `supabase.sql`.

Saves made offline are queued in the browser and sent on the next successful sync.
