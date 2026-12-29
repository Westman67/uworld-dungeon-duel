# UWorld Dungeon Duel

Two-player *Dungeon Crawler Carl* themed UWorld tracker for Christopher and Natasha Milora.

Live page: https://westman67.github.io/uworld-dungeon-duel/

## Rules
- **20 UWorld questions a day** (`FULL`). **5** keeps the streak alive (`FLOOR`) but does not count as a full day.
- **5 full days** in a Sunday–Saturday week earns the weekly loot box (Christopher: one merch pick under $75).
- **18 weighted dungeon floors** span all **3,673 UWorld questions**, starting at 100 questions on Floor 1 and escalating to 317 questions on Floor 18.
- **Never miss twice.** A missed day is never doubled the next day.
- **Holiday rest days:** Christmas Eve (`12-24`), Christmas Day (`12-25`), New Year's Eve (`12-31`), and New Year's Day (`01-01`). Skipping a rest day never breaks a streak and lowers that week's full-day loot box goal by one.
- Dates use `America/New_York`. Future dates are blocked, and correct cannot exceed completed.

## Features
- **Head-to-head Arena:** Live scoreboard with crown, leader gap, daily/weekly/weighted-floor/QBank (out of 3,673) progress bars, streak stats, and a Sun–Sat chart.
- **System AI & Foot Tax:** Dynamic banner tags (`NEW ACHIEVEMENT!`, `SYSTEM ALERT`, `SPONSOR BREAK`, `VIEWER UPDATE`), reward/penalty punchlines, and an escalating **🦶 Foot Tax** audit counter.
- **Princess Donut:** Cat photo + rotating royal rulings tailored to whoever is logging.
- **Sub-floor random loot boxes:** Drops at **25%, 50%, 75%, and 100%** of each of the 18 weighted floors (72 total boxes across 3,673 questions) into **Achievements → Loot Vault** with a pulsing Arena reminder:
  - **25% of floor — Bronze Box** (~$10–$15 online pick or partner perk)
  - **50% of floor — Silver Box** (~$15–$25 online pick or partner perk)
  - **75% of floor — Gold Box** (~$25–$40 online pick or partner perk)
  - **100% of floor — Platinum Floor-Clear Box** (~$40–$75 online splurge or VIP perk)
- **44 Achievements (including recurring Walk of Shame & QBank milestones):** Full sarcastic System AI monologues with `Reward:` / `Penalty:` lines, floor-aligned DCC milestones, 25%/50%/75%/100% UWorld QBank achievements up to 3,673 questions, and a recurring **Walk of Shame** (`🔁 ×N`) missed-day achievement that stacks and escalates whenever a non-holiday day is missed. Tap any card to replay its announcement toast and chime.
- **Spoiler-safe Books 1–7 pack & 18-Floor Descent:** Tappable auto-rotating quote bar, floor names through Floor 9 (Larracos) plus deep-dungeon landmarks through Floor 18 (The Scolopendra Club), loot comments, System AI/Donut/Foot Tax pools, and book-specific achievements controlled by **How far have you read?** in Settings.
- **Calendar, Mission Log & Backups:** Monthly grid (tap any day to load/edit), paginated edit/delete history, and JSON export/import.

## Join & Sync
1. Open the page, then go to **Settings & Sync**.
2. Enter the shared room code (12+ characters) and press **Connect**.
3. Confirm both devices use the exact same two crawler names.

## Sync & Security
Scores sync through the `daily_logs` table in Supabase. The publishable key in `index.html` is public by design. Row level security policies in `supabase.sql` only return or modify rows whose `room_code` matches the `x-room-code` header sent with each request—so the room code is the shared secret. Never post it in the repo.

Saves made offline are queued locally in an outbox and sent on the next successful sync. Opened sub-floor loot boxes, SFX/CRT preferences, reading level, and the Foot Tax click counter are stored per browser in `localStorage`.
