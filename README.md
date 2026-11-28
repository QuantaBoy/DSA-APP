# Memory Stack

[![CI](https://github.com/QuantaBoy/DSA-APP/actions/workflows/ci.yml/badge.svg)](https://github.com/QuantaBoy/DSA-APP/actions/workflows/ci.yml)

**Spaced-repetition trainer for DSA interviews and GATE (CS / DA).** Solving a problem once is easy; remembering it in an interview three months later is not. Memory Stack schedules every problem you solve for review at growing intervals (1, 3, 7, 14, 30 … 365 days), so the patterns stick.

**Live demo: [memory-stack-e6990.web.app](https://memory-stack-e6990.web.app)**

Flutter · Firebase (Auth, Firestore, Firebase AI) · Android + Web · offline-first

<p>
  <img src="test/shots/today.png" width="200" alt="Today screen">
  <img src="test/shots/flashcard_front.png" width="200" alt="Review flashcard">
  <img src="test/shots/stats.png" width="200" alt="Stats">
  <img src="test/shots/game/gate.png" width="200" alt="GATE journey">
</p>

## Features

**Revision engine**
- **Today**: problems due for revision, current streak, what is coming up this week.
- **Review**: recall the approach, check it, mark *Remembered* or *Forgot*. Remembered moves a problem up the interval ladder; forgotten drops it back.
- **Stats**: recall rate, weakest topics, recent activity.
- Daily reminder, home-screen streak widget, works offline.

**Problem sources**
- **A2Z sheet** step by step; ticking a problem adds it to your stack.
- Add problems from LeetCode, Codeforces and other sites, or import your accepted LeetCode problems by username.
- Per-problem notes, patterns, complexity and saved code; a built-in code pad runs code through Judge0.

**Practice beyond flashcards**
- **Quiz** generated from your own stack (topic, pattern, complexity, fill-the-blank), unlocking harder kinds as you level up.
- **Aptitude** MCQ cards: type them, or snap a photo / PDF and the AI reads, solves and explains each question.
- **GATE journey**: pick **DA** or **CS**, then follow the syllabus as a roadmap of sections and subtopics. Each section has a built-in MCQ test; question papers can be imported from PDF and filed under the right subtopic automatically.

**Motivation**
- XP, levels, ranks and earnable titles; streaks with celebrations; optional leaderboard.

<p>
  <img src="test/shots/game/gate_section.png" width="200" alt="GATE section with test">
  <img src="test/shots/game/quiz.png" width="200" alt="Quiz">
  <img src="test/shots/patterns.png" width="200" alt="Patterns">
  <img src="test/shots/today_dark.png" width="200" alt="Dark mode">
</p>

## Architecture

```
lib/
  logic/    pure Dart rules, no Firebase: spaced-repetition schedule, quiz builder,
            GATE syllabus + tests, levels/titles. Unit-tested.
  data/     Firestore store, sheet loading, reminders, LeetCode import,
            AI question scanner, code runner, local preferences
  screens/  Flutter UI
firestore.rules       per-user security rules (each user can only touch their own data)
firestore-tests/      rules tested against the Firestore emulator
```

- **Logic is separated from I/O**, so the scheduling and quiz rules are tested without a backend.
- **Security**: Firestore rules validate document shape and size on the server, not just in the app, and are covered by emulator tests.
- **CI** (GitHub Actions): `dart format` check, `flutter analyze`, unit and widget tests, and the Firestore rules tests on every push.

## Run it

```
flutter pub get
flutter run -d chrome      # or: flutter run   (Android phone/emulator)
flutter test --exclude-tags shots
```

Login needs a Firebase project. Create one, enable **Email/Password** and **Google** sign-in, then run `flutterfire configure` to regenerate `lib/firebase_options.dart`. Google sign-in on Android also needs the app's SHA-1 fingerprint added in the Firebase console.

Release builds read the signing key from `android/key.properties` (git-ignored):

```
flutter build apk --release
```

See [PRIVACY.md](PRIVACY.md) for the privacy policy and [SECURITY.md](SECURITY.md) for reporting issues.
