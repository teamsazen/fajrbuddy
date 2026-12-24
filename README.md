<div align="center">
<img src="ios/FajrBuddy/Assets.xcassets/AppIcon.appiconset/AppIcon.png" alt="FajrBuddy app icon" width="128" height="128">  <h1>FajrBuddy: Mission Alarms</h1>
  <p>A Fajr alarm for iPhone that rings at Fajr where you are and only goes quiet once you're truly awake.</p>
  <p>
    <img src="https://img.shields.io/badge/iOS-26.1%2B-black?logo=apple" alt="iOS 26.1+">
    <img src="https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white" alt="Swift 6">
    <img src="https://img.shields.io/badge/SwiftUI-native-0A84FF" alt="SwiftUI">
    <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-green" alt="MIT License"></a>
  </p>
</div>

FajrBuddy works out Fajr and sunrise from your location every day and sets a
real system alarm for Fajr. It rings like the Clock app does: on the Lock Screen,
through Silent mode and Focus. To turn it off you have to finish the wake-up
challenges you picked. After that, it reminds you that you'll pray Fajr,
InshaAllah, asks later whether you did, and keeps your streak.

It's free and open source, needs no account, and has no ads or tracking.

## Screenshots

<p align="center">
  <img src=".github/readme/screens/home.png" alt="Home: the next Fajr alarm, the check-in and the streak" width="200">
  <img src=".github/readme/screens/challenge.png" alt="A math challenge" width="200">
  <img src=".github/readme/screens/inshaallah.png" alt="InshaAllah screen with an ayah and its Urdu meaning" width="200">
</p>
<p align="center">
  <img src=".github/readme/screens/prayed.png" alt="Prayed: the streak grows" width="200">
  <img src=".github/readme/screens/missed.png" alt="Missed: pray it now and plan for tomorrow" width="200">
  <img src=".github/readme/screens/streak.png" alt="Streak stats and calendar" width="200">
  <img src=".github/readme/screens/settings.png" alt="Settings" width="200">
</p>

<sub>Screenshots use the app's demo data and are taken on an iPhone by a UI test (see Contributing).</sub>

## Features

- **The alarm follows Fajr.** It rings at Fajr wherever you are, and you can
  move it anywhere from 15 minutes before Fajr up to sunrise. The location
  updates each time you open the app.
- **Twelve calculation methods**, Karachi (Hanafi) by default, with the same
  times as [Rafeeq](https://github.com/teamsazen/Rafeeq).
- **A real alarm** built on AlarmKit: it plays at the iPhone's alarm volume,
  with the iPhone's default sound, the adhan or one of the app's tones.
- **Wake-up challenges.** Pick one or more:
  - Math
  - Walk a number of steps
  - Shake the phone
  - Photograph a sink or tap for wudu, checked on the device with Vision
  - A quiz made on the device by Apple Intelligence, with a built-in question
    bank when it isn't available
  - Type a phrase
  - Repeat a pattern from memory

  Each has three difficulty levels.
- **Hard to snooze through.**
  - Stop only quiets the alarm for 10 seconds.
  - Wake Up opens the challenges, and the sound keeps going until the last one
    is done.
  - Leaving the app brings the alarm back within a minute.
- **"InshaAllah, you will pray Fajr"**: a sunrise and an ayah with its Urdu
  meaning greet you after the challenges.
- **Did you pray Fajr?** A notification asks after Fajr.
  - If you prayed, you get a celebration, your streak and a hadith.
  - If you missed it, you get encouragement to pray it now as qada, an ayah of
    hope, and a plan for tomorrow: ring 10 minutes earlier, harder challenges,
    and habits for the night.
- **Streaks**: current and longest streak, Fajr prayed, the last 30 days, and a
  five-week calendar you can correct by hand.
- **Animated, accessible and native.** Everything is SwiftUI, with Dynamic Type,
  VoiceOver and Reduce Motion support, in light and dark mode.

## Requirements

- An iPhone on **iOS 26.1** or later (AlarmKit)
- **Xcode 26** or later
- [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`)

The alarm needs a real iPhone: AlarmKit, the motion sensors and the camera don't
work in the Simulator.

## Getting started

```bash
git clone https://github.com/teamsazen/fajrbuddy.git
cd fajrbuddy/ios
cp Config/Local.xcconfig.example Config/Local.xcconfig   # then put your Apple team ID in it
xcodegen
open FajrBuddy.xcodeproj
```

The Xcode project is generated from [`ios/project.yml`](ios/project.yml) and is
not committed. Run `xcodegen` again after adding, moving or removing files.

To build with your own Apple account, also change `bundleIdPrefix` and the
bundle identifiers in `project.yml` to your own.

## Project structure

```text
ios/
├── project.yml            XcodeGen spec for the app
├── Config/                Signing (your team ID stays local)
├── FajrBuddyCore/         Swift package: the logic, with tests
│   ├── Prayer/            Prayer time calculation (Adhan)
│   ├── Fajr/              Fajr window, calculation methods, alarm plan
│   ├── Challenges/        Math, memory, quiz and typing rules, difficulty
│   └── Streaks/           The Fajr log and streaks
└── FajrBuddy/             The SwiftUI app
    ├── App/               App entry, model and saved settings
    ├── Alarms/            AlarmKit scheduling, the Stop and Wake Up intents
    ├── Challenges/        The challenge screens and sensors
    ├── Motivation/        The InshaAllah screen, check-in, ayat and hadith
    ├── Streaks/           Streak card, screen and calendar
    ├── Home/ Settings/ Screens/ UI/
    └── Resources/ Sounds/ Assets.xcassets
```

Code that can be tested without an iPhone lives in `FajrBuddyCore`. Its tests
run on the Mac:

```bash
cd ios/FajrBuddyCore
swift test
```

## Privacy

FajrBuddy has no account, analytics, ads or tracking. Your location is used on
the iPhone to work out prayer times. The city name shown on the alarm card is
looked up with Apple Maps. The wudu photo is checked on the device and never
saved, and the quiz is made on the device. Your streak and settings stay on your
iPhone and in your own iCloud, so they come back on a new iPhone. Settings has
Clear All Data to remove them from both.

## Credits

- **Prayer times:** the Adhan calculation as ported in
  [Rafeeq](https://github.com/teamsazen/Rafeeq), after the Dart
  [`adhan`](https://pub.dev/packages/adhan) package and
  [Batoul Apps' Adhan](https://github.com/batoulapps/adhan-swift) (MIT).
- **Quran text and Urdu translation:** the Arabic text and Fateh Muhammad
  Jalandhry's Urdu translation are taken from Rafeeq, which gets them from
  [alquran.cloud](https://alquran.cloud).
- **Fonts** (see [Resources/Fonts](ios/FajrBuddy/Resources/Fonts)), both
  under the SIL Open Font License 1.1:
  - The Quran's Arabic is set in
    [DigitalKhatt IndoPak](https://qul.tarteel.ai/resources/font/digital-khatt-indopak-font)
    by Amine Anane, from [QUL by Tarteel](https://qul.tarteel.ai).
  - Urdu is set in [Noto Nastaliq Urdu](https://github.com/notofonts/nastaliq).
- **Adhan audio:** taken from Rafeeq.

Third-party content keeps its own license; the MIT license covers FajrBuddy's
code.

## Contributing

Contributions are welcome: bug fixes, new challenges, accessibility,
translations and corrections backed by a reliable source. Please read
[CONTRIBUTING.md](CONTRIBUTING.md) before you open an issue or a pull request.

## License

FajrBuddy is released under the [MIT License](LICENSE).

## More from us

Free and open source, with no ads.

<table>
  <tr>
    <td align="center" valign="top" width="33%">
      <br>
      <a href="https://github.com/teamsazen/rafeeq"><img src=".github/readme/apps/rafeeq.png" alt="Rafeeq app icon" width="96" height="96"></a><br><br>
      <a href="https://github.com/teamsazen/rafeeq"><b>Rafeeq</b></a><br>
      <b>Quran &amp; Prayer Times</b><br><br>
      Quran, prayer times with adhan, Qibla and Hijri calendar<br><br>
      <div align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Source code&nbsp;&nbsp;&nbsp;<a href="https://github.com/teamsazen/rafeeq/tree/main/android"><img src=".github/readme/icons/android.svg" alt="Rafeeq Android source code" title="Rafeeq Android source code" width="30" height="30" align="absmiddle"></a>&nbsp;&nbsp;&nbsp;<a href="https://github.com/teamsazen/rafeeq/tree/main/ios"><img src=".github/readme/icons/apple.svg" alt="Rafeeq iOS source code" title="Rafeeq iOS source code" width="30" height="30" align="absmiddle"></a><br><br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Links&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://play.google.com/store/apps/details?id=com.satechdev.rafeeqapp"><img src=".github/readme/icons/google-play.svg" alt="Rafeeq on Google Play" title="Rafeeq on Google Play" width="30" height="30" align="absmiddle"></a>&nbsp;&nbsp;&nbsp;<a href="https://rafeeq.teamsazen.com"><img src=".github/readme/icons/website.svg" alt="Rafeeq website" title="Rafeeq website" width="30" height="30" align="absmiddle"></a></div>
      <br>
    </td>
    <td align="center" valign="top" width="33%">
      <br>
      <a href="https://github.com/teamsazen/asmaulhusna"><img src=".github/readme/apps/asmaulhusna.png" alt="Asma'ul Husna app icon" width="96" height="96"></a><br><br>
      <a href="https://github.com/teamsazen/asmaulhusna"><b>Asma'ul Husna</b></a><br>
      <b>99 Names</b><br><br>
      Learn the 99 Names of Allah with flashcards and tasbih<br><br>
      <div align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Source code&nbsp;&nbsp;&nbsp;<a href="https://github.com/teamsazen/asmaulhusna/tree/main/native"><img src=".github/readme/icons/android.svg" alt="Asma'ul Husna Android source code" title="Asma'ul Husna Android source code" width="30" height="30" align="absmiddle"></a><br><br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Links&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://play.google.com/store/apps/details?id=com.muzamil.asmaulhusna"><img src=".github/readme/icons/google-play.svg" alt="Asma'ul Husna on Google Play" title="Asma'ul Husna on Google Play" width="30" height="30" align="absmiddle"></a>&nbsp;&nbsp;&nbsp;<a href="https://asmaulhusna.teamsazen.com"><img src=".github/readme/icons/website.svg" alt="Asma'ul Husna website" title="Asma'ul Husna website" width="30" height="30" align="absmiddle"></a></div>
      <br>
    </td>
    <td align="center" valign="top" width="33%">
      <br>
      <a href="https://github.com/teamsazen/urdu-audio-quran"><img src=".github/readme/apps/urdu-audio-quran.png" alt="Urdu Audio Quran app icon" width="96" height="96"></a><br><br>
      <a href="https://github.com/teamsazen/urdu-audio-quran"><b>Urdu Audio Quran</b></a><br>
      <b>Shamshad Ali Khan</b><br><br>
      Hear the Urdu translation and read each word as it is spoken<br><br>
      <div align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Source code&nbsp;&nbsp;&nbsp;<a href="https://github.com/teamsazen/urdu-audio-quran/tree/main/android"><img src=".github/readme/icons/android.svg" alt="Urdu Audio Quran Android source code" title="Urdu Audio Quran Android source code" width="30" height="30" align="absmiddle"></a>&nbsp;&nbsp;&nbsp;<a href="https://github.com/teamsazen/urdu-audio-quran/tree/main/ios"><img src=".github/readme/icons/apple.svg" alt="Urdu Audio Quran iOS source code" title="Urdu Audio Quran iOS source code" width="30" height="30" align="absmiddle"></a><br><br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Links&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<a href="https://play.google.com/store/apps/details?id=com.sazen.urdu.audio.quran.transcribed.shamshad.ali.khan"><img src=".github/readme/icons/google-play.svg" alt="Urdu Audio Quran on Google Play" title="Urdu Audio Quran on Google Play" width="30" height="30" align="absmiddle"></a>&nbsp;&nbsp;&nbsp;<a href="https://urduquran.teamsazen.com"><img src=".github/readme/icons/website.svg" alt="Urdu Audio Quran website" title="Urdu Audio Quran website" width="30" height="30" align="absmiddle"></a></div>
      <br>
    </td>
  </tr>
</table>
