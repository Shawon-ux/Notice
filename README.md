# Notice 101

A small, bilingual (English / বাংলা) notice board for students, on a single
screen. Unread notices stand out. Tapping a notice opens it in place and
marks it read at once. If the save fails, the change rolls back gently and a
snackbar offers **Retry**.

| Notices | Opened in place | Save failed (rollback) |
| --- | --- | --- |
| ![Notices](docs/screenshots/01_notices.png) | ![Opened](docs/screenshots/02_opened.png) | ![Rollback](docs/screenshots/03_rollback.png) |

| Loading | Empty | Error | All caught up |
| --- | --- | --- | --- |
| ![Loading](docs/screenshots/04_loading.png) | ![Empty](docs/screenshots/05_empty.png) | ![Error](docs/screenshots/06_error.png) | ![Caught up](docs/screenshots/07_caught_up.png) |

Screen recording (30 s): [`docs/screenshots/demo.mp4`](docs/screenshots/demo.mp4)

---

## How to run

Requirements: Flutter stable 3.50+ (Dart 3.14+).

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # only needed after editing annotated files
flutter run
```

Generated files (`*.g.dart`, `*.freezed.dart`) are committed, so the app
builds right after `pub get`.

```bash
flutter analyze        # no issues
dart format lib test   # already formatted
flutter test           # 27 tests
```

> **Windows:** building with plugins needs Developer Mode for symlinks
> (`start ms-settings:developers`).

### Seeing every state

Open the **Settings** sheet (the sliders icon, top right). Debug builds have
a **Debug switches** section there. Each failure switch fires once and then
turns itself off. There are no random errors.

| State | How to see it |
| --- | --- |
| **Loading** (skeletons) | Every load waits **5 s** (`MockApiConfig.loadDelay`). Launch the app, or use *Reload notices now*. |
| **Empty** | Turn on *Serve an empty list* and pull to refresh. Or comment out the marked line in `MockNoticeServer.getNotices` (`lib/features/notices/data/mock/mock_notice_server.dart`). |
| **Error** + Retry | Turn off Wi-Fi and mobile data, then launch or use *Reload notices now*. Turn it back on and tap **Retry**. Without touching the network: turn on *Fail next load*, then *Reload notices now*. |
| **Rollback** | Turn on *Fail next save*, then open an unread notice (or swipe it, or tap *Mark all read*). The notice goes back to unread and a snackbar offers **Retry**. |
| **All caught up** | Tap the **Unread** chip after reading everything (or tap *Mark all read*). |
| **Restart persistence** | Read a notice, kill the app, open it again. It is still read. |

---

## What's in it

**Must have**
- Notices come through a repository from a mock API: a Dio
  `HttpClientAdapter` backed by `assets/mock/notices.json`, which has 12
  notices in English and Bangla.
- All / Unread filter chips, an unread count badge, and pull to refresh.
- Optimistic mark-as-read when a notice is opened, and **Mark all read**.
  Both roll back if the save fails, and both ignore double taps.
- Notices open in place; there is no detail screen.
- Read state survives a restart (`shared_preferences`).
- Loading skeletons, an empty state, and an error state with Retry.

**Bonus**
- Category chips: Exams, Classes, General.
- Swipe either way to mark read or unread, with **Undo**.
- An attachment chip when a notice has a link. Tapping it copies the link.

**Also**
- Light, dark and system theme, saved.
- English and Bangla, saved. Bangla digits are used in Bangla ("২ ঘণ্টা আগে").
- A calm, scannable layout: notices are grouped by day (Today, Yesterday,
  Earlier this week, Older), a summary line sits under the title, the
  filter chips scroll and show an unread count, loading uses card-shaped
  shimmer skeletons, and cards fade in one after another.
- Unread is never shown by colour alone: a bold title, a **New** label, a
  corner dot, an accent bar and a screen-reader label all mark it. Read notices fade back.

## Mock API

| Call | Returns |
| --- | --- |
| `GET /notices` | `200 { server_time, notices: [...] }` |
| `GET /notices?filter=unread` | same shape, only `is_read: false` |
| `POST /notices/{id}/read` | `200 { id, is_read: true }` |
| `POST /notices/read-all` | `200 { updated: <count> }` |
| `POST /notices/{id}/unread` | `200 { id, is_read: false }`: added for swipe and undo |

Read flags live in memory inside the mock server, so the next GET returns
the new state. They are also saved on the device and applied on top of
what the server sends, so they survive a restart.

## Architecture

```
lib/
  main.dart                  composition root: binds the domain repository to its implementation
  app.dart                   MaterialApp.router, theme and locale
  core/
    theme/                   palette, AppTheme (light/dark), AppSpacing and NoticeColors theme extensions
    l10n/                    supported locales, Bangla digit helper
    router/                  go_router
    storage/                 SharedPreferences provider
    debug/                   debug switches (fail next load or save, empty list)
  features/
    notices/
      domain/                Notice entity, NoticeCategory, NoticeFailure, NoticeRepository contract
      data/                  DTOs (freezed/json), mock server + Dio adapter, local read-state store, repository implementation
      presentation/          controllers (Riverpod codegen), screen, widgets, time formatter
    settings/
      presentation/          theme-mode controller, settings sheet
assets/
  mock/notices.json          the 12 notices
  translations/en.json, bn.json
```

**Screens never import the data layer.** `NoticeRepository` and its
provider live in `domain/`. The provider throws until `main.dart` overrides
it with the data-layer implementation. Presentation only sees the domain.

## Key decisions

- **Optimistic updates with targeted rollback.** `NoticesController`
  changes the list first and then calls the API. On failure it restores
  only the notices that call changed. If "Mark all read" fails, notices
  that were already read stay read.
- **Double-tap guard.** Each notice being saved is tracked in a `_pending`
  map, and a repeat call returns `SaveOutcome.skipped`. A refresh that lands
  mid-save re-applies the pending state, so the screen never flickers.
- **The controller returns a result; the screen shows feedback.** The
  controller returns `saved`, `skipped` or `failed`. The screen decides on
  the snackbar (Retry or Undo). Raw errors are mapped to `NoticeFailure`
  in the repository and never reach the UI as text.
- **The Unread filter keeps the open notice visible** until you close it.
  Otherwise opening a notice would make it vanish while you read it.
- **The list always fetches everything and filters on the device.** The
  badge needs the full count, and switching filters is instant. The API
  still supports `?filter=unread`, and the repository and tests use it.
- **Riverpod auto-retry is off** (`ProviderScope(retry: ...)`). Errors are
  shown with a Retry button instead of being retried silently.
- **"Offline" is real.** The mock adapter checks `connectivity_plus`. With
  the network off it raises a real Dio connection error, which the error
  state handles.
- **Mock timestamps are shifted** so the newest notice is always about 45
  minutes old. The brief's sample had only times of day, and relative
  labels like "2 h ago" and "Yesterday" need full dates.
- **Material comes from `material_ui`.** In this Flutter version
  `package:flutter/material.dart` is deprecated. Its localizations delegate
  is registered next to easy_localization's.
- **Load delay is 5 s, save delay is 0.7 s.** The brief asks for 5 s on
  loads so the skeletons can be checked. A short save delay keeps the
  optimistic update and the rollback easy to see.

## What I cut

- Opening attachment links. The mock links point to example.com, so the
  chip copies the link instead of adding `url_launcher`.
- Pagination and real-time updates. Twelve notices don't need them.
- `riverpod_lint` / `custom_lint`. Their versions currently clash with
  `freezed_annotation` 3 and the Riverpod 3.5 packages.
- Golden tests and integration tests. The widget and unit tests cover
  behaviour.

## With more time

- A real backend, plus an offline queue that replays failed saves when the
  device is back online.
- Deep links to a single notice (`/notices/:id`) through go_router.
- Golden tests for light, dark, English and Bangla, and an integration test
  that records the demo.
- Typed translation keys (codegen) instead of string keys.

## AI usage log

I used Claude Code to build this project. Every prompt I gave it is listed
in order in [`docs/AI_PROMPTS.md`](docs/AI_PROMPTS.md).

## License

Copyright 2026 [Your Name]

Licensed under the [Apache License, Version 2.0](LICENSE). You may not use
this project except in compliance with the License. Unless required by
applicable law or agreed to in writing, software distributed under the
License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
CONDITIONS OF ANY KIND, either express or implied. See the License for the
specific language governing permissions and limitations under the License.
