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

### Prompt 5

> did you run it if yes give me the link of run

**Result:** Confirmed the app was running and gave the local link
(http://localhost:8686).

### Prompt 6

> stop the run

**Result:** Stopped the running app.

### Prompt 7

> now i wan to run it on my phone so give me like this type link http://192.168.0.101:8686
> so that i can run it on my phone i set up in my phn to view it just give me the accessible link in phn

**Result:** Served the app on the local network
(`flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8686`) at
http://192.168.0.101:8686.

### Prompt 8

> i want to do it through usb connection

**Result:** Forwarded the port over USB with `adb reverse tcp:8686 tcp:8686`
and opened http://localhost:8686 on the phone.

### Prompt 9

> yeah it worked well

**Result:** Listed the screenshots and the recording to capture for the
README.

### Prompt 10

> give a apache 2.0 licenece

**Result:** Added the Apache License 2.0 (`LICENSE`) and a License section
to the README.

---

## How I used the output

I reviewed every file before committing. I ran `flutter analyze`,
`dart format` and `flutter test` after each part, and checked each state on
a device using the debug switches described in the README.
