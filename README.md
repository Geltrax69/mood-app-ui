# Mood — Paul Wilson (UI build)

A Flutter mood / mental-wellness app UI, built from the supplied
reference images: mood check-in, "What's worrying you?", Home
("Hello, Paul 👋"), and Profile (Mon–Sun mood chart).

Run: `flutter run` (or `flutter build web --release`).

## Design system (from the reference)

- **Font: Zona Pro** — commercial, not bundled. Headings use the
  system grotesque at w800 / -0.5 tracking as the closest stand-in;
  drop licensed Zona Pro files in `assets/fonts/` to swap it in.
- **Colours:** sky `#49CBEB`, mint `#7CE8C0`, background `#F4F5F6`,
  white `#FFFFFF`, ink `#111418`, pink `#F9A8D4` (Happy face),
  mint `#7CE8C0` (Calm face). Note: the reference's second swatch
  is mint green but its label reads `#000000` — wrong for the swatch
  shown, so mint here is sampled from the swatch itself.
- **Face + chart are drawn, not images:** `lib/face.dart`
  (CustomPainter doodle face — dot eyes, curved nose, big smile,
  hair loop; calm closes the eyes) and `lib/chart.dart`
  (smooth Mon–Sun line, Calm on Thu, Happy on Sun).

## Skills used

- **emil-design-eng** (`emilkowalski/skills`) — re-pulled fresh from
  the repo into `~/workspace/ui-skills/emil-skills/` and updated the
  installed copies (`~/workspace/skills/emil-design-eng/`,
  `~/workspace/custom-skills/local-emil-design-eng/`; the only change
  was a Motion 14.2 note, +2 lines). Applied: press feedback
  scale 0.97 in 150ms with strong ease-out
  (`cubic-bezier(0.23, 1, 0.32, 1)`), animations under 300ms,
  ease-out for entering, **no animation on the bottom nav** (tapped
  dozens of times a day — the skill's decision framework says none).
- Plus the four skills from the School_App_UI fix, already in
  `~/workspace/ui-skills/`: ui-ux-pro-max (44px targets, 8px+
  spacing, content-driven height), taste-skill (equal edges, renders
  at 390px), impeccable Operate mode, designer-skills QA checklist.

## Screens / flow

1. Check-in: pick a mood (face + chips recolour), Next → pick
   worries (multi-select, Anxiety pre-selected as in the reference),
   Next/Skip → Home.
2. Home: greeting + bell, search, Emotional Balance (black, 15 min)
   / Calm Relaxation (white, 12 min), Special for you (Morning
   Gratitude 5 min, Serenity Before Sleep 10 min), today's-mood strip.
3. Profile: Paul Wilson (initials avatar — no photo was supplied),
   week chart, quote card, Settings / Language / FAQ.
4. Sessions / Journal tabs are labelled placeholders — the reference
   shows only their nav icons.

Tapping a session shows a "Playing — …" bar at the bottom (demo
only, no audio). Demo data only, no backend, no auth.
