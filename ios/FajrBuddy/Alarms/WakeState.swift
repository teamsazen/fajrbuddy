import FajrBuddyCore
import Foundation

/// Where this morning's wake-up stands, kept in UserDefaults so the alarm's buttons
/// (run by iOS, maybe with the app closed) and the app agree.
struct WakeState: Sendable {
    /// A safety limit only: at 10 seconds apart this is hours of ringing, so in practice
    /// the alarm keeps coming back until the challenges are done.
    static let maxReRings = 1_000
    /// A wake-up left unfinished this long ago is forgotten.
    static let pendingLifetime: TimeInterval = 6 * 3600

    /// UserDefaults is thread-safe; it's read fresh so this type can be shared.
    private var defaults: UserDefaults { DemoMode.defaults }

    private enum Key: String {
        case pendingSince, pendingIsTest, completedDay, dailyAlarmIDs, reRingIDs, reRingCount, testAlarmIDs, backupAlarmID
    }

    // MARK: - The morning's wake-up

    /// Set when the alarm has rung and the challenges aren't done yet.
    var pendingSince: Date? {
        guard let date = defaults.object(forKey: Key.pendingSince.rawValue) as? Date,
              Date.now.timeIntervalSince(date) < Self.pendingLifetime else { return nil }
        return date
    }

    /// Whether the wake-up waiting is from Test Alarm, which doesn't count as the morning's.
    var pendingIsTest: Bool { defaults.bool(forKey: Key.pendingIsTest.rawValue) }

    /// The alarm that just rang decides whether this is a test: an older wake-up left
    /// behind must not make a test look like the morning's (or the other way round).
    func markPending(isTest: Bool) {
        if pendingSince == nil {
            defaults.set(Date.now, forKey: Key.pendingSince.rawValue)
        }
        defaults.set(isTest, forKey: Key.pendingIsTest.rawValue)
    }

    func clearPending() {
        defaults.removeObject(forKey: Key.pendingSince.rawValue)
        defaults.removeObject(forKey: Key.pendingIsTest.rawValue)
        defaults.set(0, forKey: Key.reRingCount.rawValue)
    }

    func isCompleted(on day: LocalDate) -> Bool {
        defaults.string(forKey: Key.completedDay.rawValue) == day.description
    }

    func markCompleted(on day: LocalDate) {
        defaults.set(day.description, forKey: Key.completedDay.rawValue)
        clearPending()
    }

    // MARK: - Alarm IDs

    /// The once-a-morning Fajr alarms.
    var dailyAlarmIDs: [UUID] {
        get { ids(.dailyAlarmIDs) }
        nonmutating set { setIDs(newValue, .dailyAlarmIDs) }
    }

    /// The alarms that come back after Stop until the challenges are done.
    var reRingIDs: [UUID] {
        get { ids(.reRingIDs) }
        nonmutating set { setIDs(newValue, .reRingIDs) }
    }

    var reRingCount: Int {
        get { defaults.integer(forKey: Key.reRingCount.rawValue) }
        nonmutating set { defaults.set(newValue, forKey: Key.reRingCount.rawValue) }
    }

    /// Alarms from Test Alarm and their comebacks: they behave like the real one,
    /// but finishing them doesn't count as the morning's.
    var testAlarmIDs: [UUID] {
        get { ids(.testAlarmIDs) }
        nonmutating set { setIDs(newValue, .testAlarmIDs) }
    }

    /// The alarm set a little ahead while the challenges are open, pushed back again and
    /// again; it only rings if the app stops doing that (closed or killed).
    var backupAlarmID: UUID? {
        get { defaults.string(forKey: Key.backupAlarmID.rawValue).flatMap(UUID.init(uuidString:)) }
        nonmutating set { defaults.set(newValue?.uuidString, forKey: Key.backupAlarmID.rawValue) }
    }

    func isTest(_ alarmID: String) -> Bool {
        testAlarmIDs.contains { $0.uuidString == alarmID }
    }

    private func ids(_ key: Key) -> [UUID] {
        (defaults.stringArray(forKey: key.rawValue) ?? []).compactMap(UUID.init(uuidString:))
    }

    private func setIDs(_ ids: [UUID], _ key: Key) {
        defaults.set(ids.map(\.uuidString), forKey: key.rawValue)
    }
}
