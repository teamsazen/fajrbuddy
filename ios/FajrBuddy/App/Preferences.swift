import FajrBuddyCore
import Foundation

/// The saved settings. The app and the alarm's buttons (which may run while the app
/// is closed) both read them from here. The Fajr log and the alarm's settings are
/// also kept in iCloud, so they come back on a new iPhone or a fresh install.
struct Preferences: Sendable {
    /// UserDefaults is thread-safe; it's read fresh so this type can be shared.
    private var defaults: UserDefaults { DemoMode.defaults }
    /// iCloud's key-value store, shared by FajrBuddy's builds; none in demo mode.
    private var cloud: NSUbiquitousKeyValueStore? { DemoMode.isOn ? nil : .default }

    private enum Key: String, CaseIterable {
        case place, method, offset, alarmOn, sound, challenges, difficulty, locatedAt, fajrLog

        /// Where you are stays on this iPhone; the rest follows you through iCloud.
        var isInCloud: Bool { self != .place && self != .locatedAt }
    }

    private func save(_ value: Any?, _ key: Key) {
        defaults.set(value, forKey: key.rawValue)
        if key.isInCloud {
            cloud?.set(value, forKey: key.rawValue)
        }
    }

    // MARK: - iCloud

    /// On opening: a setting only on this iPhone goes up to iCloud, one only in iCloud
    /// comes down (a fresh install), and the two Fajr logs are joined.
    func syncWithCloud() {
        guard let cloud else { return }
        cloud.synchronize()
        for key in Key.allCases where key.isInCloud && key != .fajrLog {
            let here = defaults.object(forKey: key.rawValue)
            let there = cloud.object(forKey: key.rawValue)
            if here == nil, let there {
                defaults.set(there, forKey: key.rawValue)
            } else if there == nil, let here {
                cloud.set(here, forKey: key.rawValue)
            }
        }
        fajrLog = cloudFajrLog.merging(fajrLog)
    }

    /// iCloud changed from another device or build: its settings win, and its log is joined in.
    func takeCloudChanges() {
        guard let cloud else { return }
        for key in Key.allCases where key.isInCloud && key != .fajrLog {
            if let there = cloud.object(forKey: key.rawValue) {
                defaults.set(there, forKey: key.rawValue)
            }
        }
        fajrLog = fajrLog.merging(cloudFajrLog)
    }

    /// Removes the Fajr log and the settings here and in iCloud. Where you are stays.
    func clearAll() {
        for key in Key.allCases where key.isInCloud {
            defaults.removeObject(forKey: key.rawValue)
            cloud?.removeObject(forKey: key.rawValue)
        }
        cloud?.synchronize()
    }

    private var cloudFajrLog: FajrLog {
        cloud?.data(forKey: Key.fajrLog.rawValue).flatMap { try? JSONDecoder().decode(FajrLog.self, from: $0) } ?? FajrLog()
    }

    /// Which mornings Fajr was prayed.
    var fajrLog: FajrLog {
        get { defaults.data(forKey: Key.fajrLog.rawValue).flatMap { try? JSONDecoder().decode(FajrLog.self, from: $0) } ?? FajrLog() }
        nonmutating set { save(try? JSONEncoder().encode(newValue), .fajrLog) }
    }

    var place: SavedPlace? {
        get { defaults.data(forKey: Key.place.rawValue).flatMap { try? JSONDecoder().decode(SavedPlace.self, from: $0) } }
        nonmutating set { save(newValue.flatMap { try? JSONEncoder().encode($0) }, .place) }
    }

    /// When the location was last found, so opening the app often doesn't ask every time.
    var locatedAt: Date? {
        get { defaults.object(forKey: Key.locatedAt.rawValue) as? Date }
        nonmutating set { save(newValue, .locatedAt) }
    }

    var method: FajrMethod {
        get { FajrMethod(rawValue: defaults.string(forKey: Key.method.rawValue) ?? "") ?? .standard }
        nonmutating set { save(newValue.rawValue, .method) }
    }

    /// Minutes after Fajr the alarm rings; negative is before. 0, at Fajr, is the default.
    var offsetMinutes: Int {
        get { defaults.integer(forKey: Key.offset.rawValue) }
        nonmutating set { save(newValue, .offset) }
    }

    var isAlarmOn: Bool {
        get { defaults.object(forKey: Key.alarmOn.rawValue) as? Bool ?? true }
        nonmutating set { save(newValue, .alarmOn) }
    }

    var sound: AlarmSound {
        get { AlarmSound(rawValue: defaults.string(forKey: Key.sound.rawValue) ?? "") ?? .standard }
        nonmutating set { save(newValue.rawValue, .sound) }
    }

    /// Math alone until others are picked.
    var challenges: [ChallengeKind] {
        get { ChallengeKind.decode(defaults.string(forKey: Key.challenges.rawValue)) }
        nonmutating set { save(ChallengeKind.encode(newValue), .challenges) }
    }

    var difficulty: Difficulty {
        get { Difficulty(rawValue: defaults.string(forKey: Key.difficulty.rawValue) ?? "") ?? .standard }
        nonmutating set { save(newValue.rawValue, .difficulty) }
    }
}
