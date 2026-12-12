# Mood — a mental-wellness app UI in Flutter

A Flutter mood / mental-wellness app UI, built from reference images:
mood check-in, "What's worrying you?", Home ("Hello, Paul 👋"), and
Profile with a Mon–Sun mood chart. Demo data only — no backend, no
auth, no audio.

<p>
  <img src="docs/screenshots/checkin.png" width="200" alt="Mood check-in screen — Happy selected, doodle face">
  <img src="docs/screenshots/worries.png" width="200" alt="What's worrying you? — Anxiety selected">
  <img src="docs/screenshots/home.png" width="200" alt="Home — Hello, Paul, session cards">
  <img src="docs/screenshots/profile.png" width="200" alt="Profile — Paul Wilson, weekly mood chart">
</p>

*Screenshots captured from the Flutter web build (`flutter build web`)
running in headless Chromium at a 390×844 phone viewport.*

## Screens / flow

1. **Check-in** — pick a mood (the doodle face and chips recolour),
   Next → pick what's worrying you (multi-select, Anxiety
   pre-selected as in the reference), Next/Skip → Home.
2. **Home** — greeting + bell, search, Emotional Balance (black,
   15 min) / Calm Relaxation (white, 12 min), "Special for you"
   (Morning Gratitude 5 min, Serenity Before Sleep 10 min), and a
   today's-mood strip.
3. **Profile** — Paul Wilson (initials avatar; no photo was supplied
   in the reference), weekly mood chart, quote card, and
   Settings / Language / FAQ rows.
4. Sessions / Journal tabs are labelled placeholders — the reference
   shows only their nav icons.

Tapping a session shows a "Playing — …" bar at the bottom (demo only,
no audio).

## Stack

- **Flutter / Dart** (SDK `^3.13.5`), Material 3, no third-party
  packages beyond `cupertino_icons`.
- **Custom painters, no image assets:** `lib/face.dart` draws the
  doodle face (dot eyes, curved nose, big smile, hair loop; Calm
  closes the eyes) and `lib/chart.dart` draws the smooth Mon–Sun
  line (Calm on Thu, Happy on Sun).
- Targets Android, iOS, web, and desktop from the standard Flutter
  project layout.

## Run it

```sh
flutter pub get
flutter run              # on a connected device/emulator
# or
flutter build web --release
```

## Tests

```sh
flutter test
```

- `test/widget_test.dart` — flow tests: check-in → worries → Home,
  Profile tab contents, and no-overflow at 320px wide.
- `test/golden_test.dart` — golden renders of check-in, Home, and
  Profile at 390×844 (`test/goldens/`).

## Design notes

- **Font: Zona Pro** in the reference — commercial, so not bundled.
  Headings use the system grotesque at w800 / −0.5 tracking as the
  closest stand-in; drop licensed Zona Pro files in `assets/fonts/`
  to swap it in.
- **Colours:** sky `#49CBEB`, mint `#7CE8C0`, background `#F4F5F6`,
  white `#FFFFFF`, ink `#111418`, pink `#F9A8D4` (Happy face). The
  reference's second swatch is mint green but its label reads
  `#000000` — wrong for the swatch shown, so mint here is sampled
  from the swatch itself.
- **Motion:** press feedback scale 0.97 in 150ms with a strong
  ease-out (`cubic-bezier(0.23, 1, 0.32, 1)`), animations under
  300ms, ease-out for entering, and no animation on the bottom nav
  (tapped dozens of times a day).

## Design rights

This UI was built from reference images for learning and portfolio
purposes. The code in this repository is original, but the reference
designs themselves belong to their respective creators — this project
is not affiliated with or endorsed by them, and the design should not
be reused commercially without their permission.

## Licence

The code is released under the [MIT licence](LICENSE). The
design-rights note above still applies to the reference design.
