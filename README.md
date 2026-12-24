# UWorld Dungeon Duel

Two-player *Dungeon Crawler Carl* themed UWorld tracker for Christopher and Natasha Milora.

Live page: https://westman67.github.io/uworld-dungeon-duel/

## Rules
- **20 UWorld questions a day** (`FULL`). **5** keeps the streak alive (`FLOOR`) but does not count as a full day.
- **5 full days** in a Sunday–Saturday week earns the weekly loot box (Christopher: one merch pick under $75).
- **Every 100 total questions** earns a new level and descends one dungeon floor.
- **Never miss twice.** A missed day is never doubled the next day.
- **Holiday rest days:** Christmas Eve (`12-24`), Christmas Day (`12-25`), New Year's Eve (`12-31`), and New Year's Day (`01-01`). Skipping a rest day never breaks a streak and lowers that week's full-day loot box goal by one.
- Dates use `America/New_York`. Future dates are blocked, and correct cannot exceed completed.

## Features
- **Head-to-head Arena:** Live scoreboard with crown, leader gap, daily/weekly/floor progress bars, streak stats, and a Sun–Sat chart.
- **System AI & Foot Tax:** Dynamic banner tags (`NEW ACHIEVEMENT!`, `SYSTEM ALERT`, `SPONSOR BREAK`, `VIEWER UPDATE`), reward/penalty punchlines, and an escalating **🦶 Foot Tax** audit counter.
- **Princess Donut:** Cat photo + rotating royal rulings tailored to whoever is logging.
- **Sub-floor random loot boxes:** Drops every 25 total questions into **Achievements → Loot Vault** with a pulsing Arena reminder:
  - **25 Qs — Bronze Box** (~$10–$15 online pick or partner perk)
  - **50 Qs — Silver Box** (~$15–$25 online pick or partner perk)
  - **75 Qs — Gold Box** (~$25–$40 online pick or partner perk)
  - **100 Qs — Platinum Floor-Clear Box** (~$40–$75 online splurge or VIP perk)
- **40 Achievements (including recurring Walk of Shame):** Full sarcastic System AI monologues with `Reward:` / `Penalty:` lines, plus a recurring **Walk of Shame** (`🔁 ×N`) missed-day achievement that stacks and escalates whenever a non-holiday day is missed. Tap any card to replay its announcement toast and chime.
- **Spoiler-safe Books 1–7 pack:** Tappable auto-rotating quote bar, floor names through Floor 9 (Larracos), loot comments, System AI/Donut/Foot Tax pools, and book-specific achievements controlled by **How far have you read?** in Settings.
- **Calendar, Mission Log & Backups:** Monthly grid (tap any day to load/edit), paginated edit/delete history, and JSON export/import.

## Join & Sync
1. Open the page, then go to **Settings & Sync**.
2. Enter the shared room code (12+ characters) and press **Connect**.
3. Confirm both devices use the exact same two crawler names.

## Sync & Security
Scores sync through the `daily_logs` table in Supabase. The publishable key in `index.html` is public by design. Row level security policies in `supabase.sql` only return or modify rows whose `room_code` matches the `x-room-code` header sent with each request—so the room code is the shared secret. Never post it in the repo.

Saves made offline are queued locally in an outbox and sent on the next successful sync. Opened sub-floor loot boxes, SFX/CRT preferences, reading level, and the Foot Tax click counter are stored per browser in `localStorage`.
