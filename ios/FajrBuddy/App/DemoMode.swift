import FajrBuddyCore
import Foundation

/// A sample setup for screenshots, started with the `-demo` launch argument
/// (and `-demoScreen <name>` to open a screen). It keeps its data apart from yours
/// and never sets alarms, asks for permissions or finds your location.
enum DemoMode {
    static let isOn = ProcessInfo.processInfo.arguments.contains("-demo")

    /// The screen to open: challenge, done, prayed or missed.
    static var screen: String? {
        let arguments = ProcessInfo.processInfo.arguments
        guard let index = arguments.firstIndex(of: "-demoScreen"), arguments.indices.contains(index + 1) else { return nil }
        return arguments[index + 1]
    }

    private static let suiteName = "FajrBuddyDemo"

    /// Where settings and the Fajr log are kept: the demo's own store when it's on.
    nonisolated(unsafe) static let defaults: UserDefaults = isOn ? (UserDefaults(suiteName: suiteName) ?? .standard) : .standard

    /// Lahore, a sample streak of 12 days (the longest 21), and this morning unanswered.
    static func seed(_ preferences: Preferences, today: LocalDate) {
        defaults.removePersistentDomain(forName: suiteName)
        preferences.place = SavedPlace(latitude: 31.5204, longitude: 74.3587, city: "Lahore")
        preferences.locatedAt = .now
        preferences.challenges = [.math, .steps, .memory, .quiz]
        preferences.difficulty = .normal
        preferences.sound = .adhan

        var log = FajrLog()
        let missed: Set<Int> = [13, 35, 38, 41]
        for back in 1...45 {
            log.record(!missed.contains(back), on: today.minusDays(back))
        }
        preferences.fajrLog = log
    }
}
