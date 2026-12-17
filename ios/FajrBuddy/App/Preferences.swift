import FajrBuddyCore
import Foundation

/// The saved settings. The app and the alarm's buttons (which may run while the app
/// is closed) both read them from here.
struct Preferences: Sendable {
    /// UserDefaults is thread-safe; it's read fresh so this type can be shared.
    private var defaults: UserDefaults { DemoMode.defaults }

    private enum Key: String {
        case place, method, offset, alarmOn, sound, challenges, difficulty, locatedAt, fajrLog
    }

    /// Which mornings Fajr was prayed.
    var fajrLog: FajrLog {
        get { defaults.data(forKey: Key.fajrLog.rawValue).flatMap { try? JSONDecoder().decode(FajrLog.self, from: $0) } ?? FajrLog() }
        nonmutating set { defaults.set(try? JSONEncoder().encode(newValue), forKey: Key.fajrLog.rawValue) }
    }

    var place: SavedPlace? {
        get { defaults.data(forKey: Key.place.rawValue).flatMap { try? JSONDecoder().decode(SavedPlace.self, from: $0) } }
        nonmutating set { defaults.set(newValue.flatMap { try? JSONEncoder().encode($0) }, forKey: Key.place.rawValue) }
    }

    /// When the location was last found, so opening the app often doesn't ask every time.
    var locatedAt: Date? {
        get { defaults.object(forKey: Key.locatedAt.rawValue) as? Date }
        nonmutating set { defaults.set(newValue, forKey: Key.locatedAt.rawValue) }
    }

    var method: FajrMethod {
        get { FajrMethod(rawValue: defaults.string(forKey: Key.method.rawValue) ?? "") ?? .standard }
        nonmutating set { defaults.set(newValue.rawValue, forKey: Key.method.rawValue) }
    }

    /// Minutes after Fajr the alarm rings; negative is before. 0, at Fajr, is the default.
    var offsetMinutes: Int {
        get { defaults.integer(forKey: Key.offset.rawValue) }
        nonmutating set { defaults.set(newValue, forKey: Key.offset.rawValue) }
    }

    var isAlarmOn: Bool {
        get { defaults.object(forKey: Key.alarmOn.rawValue) as? Bool ?? true }
        nonmutating set { defaults.set(newValue, forKey: Key.alarmOn.rawValue) }
    }

    var sound: AlarmSound {
        get { AlarmSound(rawValue: defaults.string(forKey: Key.sound.rawValue) ?? "") ?? .standard }
        nonmutating set { defaults.set(newValue.rawValue, forKey: Key.sound.rawValue) }
    }

    /// Math alone until others are picked.
    var challenges: [ChallengeKind] {
        get { ChallengeKind.decode(defaults.string(forKey: Key.challenges.rawValue)) }
        nonmutating set { defaults.set(ChallengeKind.encode(newValue), forKey: Key.challenges.rawValue) }
    }

    var difficulty: Difficulty {
        get { Difficulty(rawValue: defaults.string(forKey: Key.difficulty.rawValue) ?? "") ?? .standard }
        nonmutating set { defaults.set(newValue.rawValue, forKey: Key.difficulty.rawValue) }
    }
}
