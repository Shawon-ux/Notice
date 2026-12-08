# AI usage log

Tool: **Claude Code** (Anthropic), run in the project folder.

Every prompt I gave it, in order, word for word. The assessment brief PDF
was in the project folder and the AI read it.

---

### Prompt 1

> i give you a project file named assesment brief. according to this make me a flutter app and i have to give minimum 3 comit so make the things in 3 part so you divide it in 3 parts when it done you ask me commit and take a ans if commited yes and then next part then say commit it if i say yes then do last part this way and make the whole project

**Result:** Part 1. Project setup, theme, localization (en/bn), mock API
(Dio adapter + in-memory server), domain and data layers, and repository
tests. → Commit 1.

### Prompt 2

> i commit this part now you can do second part and you not need to do commit i will do it manually just say you can comit this part if say yes then  you star nex part. for now do 2nd part

**Result:** Part 2. Notices screen: skeleton, empty and error states, filter
chips, unread badge, open in place, optimistic mark read and mark all read
with rollback and Retry, pull to refresh, double-tap guard, controller and
widget tests. → Commit 2.

### Prompt 3

> yes start

**Result:** Part 3. Category chips, swipe to read/unread with Undo,
attachment chip, settings sheet (language, theme, debug switches), README
and this log. → Commit 3.

### Prompt 4

> give some nice frontend work and run the project

**Result:** UI polish. Day sections (Today / Yesterday / Earlier this
week / Older), a summary line under the title, scrollable filter chips with
category icons and an unread count, and softly tinted unread cards with a
corner dot, a "New" pill and a chevron that rotates when a card opens.
Also a small press effect, a staggered entrance, card-shaped shimmer
skeletons, snackbars with icons, and an animated icon for the empty and
error states. Then the app was run in Chrome.

---

## How I used the output

I reviewed every file before committing. I ran `flutter analyze`,
`dart format` and `flutter test` after each part, and checked each state on
a device using the debug switches described in the README.
