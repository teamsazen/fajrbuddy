# Contributing to FajrBuddy

Thank you for wanting to help people wake up for Fajr. FajrBuddy is small,
free and open source, and every change is reviewed with care. Please read this
page before you open an issue or a pull request.

## What makes a good contribution

- **A bug you found and fixed.** Examples: the alarm not ringing, a challenge
  that can't be finished, or wrong Fajr or sunrise times. Name the iPhone and
  iOS version you tested on.
- **A new wake-up challenge** that really wakes you up. It should work offline,
  run on the device and respect accessibility settings.
- **Accessibility**: VoiceOver, Dynamic Type, contrast, Reduce Motion.
- **Translations and religious content with a reliable source.**
  - An ayah needs its surah and ayah number and the translation's name.
  - A hadith needs its collection and number.
  - Machine-translated text is not accepted.
- **A clear improvement** to how the app looks or works, with before and after
  screenshots.

Please don't send:

- Changes for their own sake, such as renaming, reformatting or rewriting code
  that already works
- New third-party libraries or SDKs, analytics, ads, or anything that needs an
  account. Open an issue first if you think one is truly needed.
- Religious content without a source

Not sure? [Open an issue](https://github.com/teamsazen/fajrbuddy/issues) and
ask first.

## Setting up

You need Xcode 26 or later, [XcodeGen](https://github.com/yonaskolb/XcodeGen)
and an iPhone on iOS 26.1 or later. AlarmKit doesn't ring in the Simulator.

```bash
cd ios
cp Config/Local.xcconfig.example Config/Local.xcconfig   # your Apple team ID
xcodegen
open FajrBuddy.xcodeproj
```

Change `bundleIdPrefix` and the bundle identifiers in `project.yml` to your own
to run it on your iPhone, but don't commit that change. `Config/Local.xcconfig`
is ignored by git, so your team ID stays on your Mac.

## How the code is organized

- **`ios/FajrBuddyCore`** is a Swift package with the logic that needs no
  iPhone: prayer times, the Fajr window, challenge rules and streaks.
  - New logic belongs here, with tests.
  - Run the tests with `cd ios/FajrBuddyCore && swift test`.
- **`ios/FajrBuddy`** is the SwiftUI app, in one folder per feature.

## Screenshots

The README's screenshots come from a UI test on a real iPhone. It uses demo data
(a sample streak in Lahore) kept apart from your own, and it never sets alarms.
Keep the iPhone unlocked while it runs:

```bash
cd ios
xcodebuild test -project FajrBuddy.xcodeproj -scheme FajrBuddy \
  -destination 'id=<your iPhone>' -resultBundlePath Screenshots.xcresult
xcrun xcresulttool export attachments --path Screenshots.xcresult --output-path Screenshots
```

To try the demo yourself, run the app with the `-demo` launch argument. Add
`-demoScreen challenge`, `done`, `prayed` or `missed` to open one screen.

## Code style

- SwiftUI only. Don't add UIKit unless SwiftUI has no way to do it.
- Swift 6 with strict concurrency. The app model is `@MainActor @Observable`.
- One type per file, in the folder of the feature it belongs to.
- Use `foregroundStyle`, `NavigationStack` and `sheet(item:)`, not their
  older replacements.
- Support Dynamic Type, VoiceOver and Reduce Motion in every new screen.
- Put user-facing text in `LocalizedStringResource` or string literals that
  can be localized.
- Comments explain why, not what.

## Pull requests

1. Fork the repository and create a branch from `main`.
2. Keep each pull request to one change. Small commits with clear messages
   make it easier to review.
3. Make sure the app builds and `swift test` passes.
4. Describe:
   - what changed and why
   - how you tested it, on which iPhone and iOS version
   - screenshots for anything visible
5. Link the issue it fixes, if there is one.

## Reporting bugs

Open an issue with:

- the iPhone model and iOS version
- the steps to reproduce it, what you expected and what happened
- for alarm problems, a screenshot of **Settings › Alarm Log** in the app

## Code of conduct

Be kind and respectful. This project is about helping each other with Fajr, and
everyone is welcome.

By contributing, you agree that your contribution is licensed under the
[MIT License](LICENSE).
