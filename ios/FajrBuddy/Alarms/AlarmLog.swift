import Foundation

/// A short record of what the alarm did, shown in Settings › Alarm Log, to check that
/// Stop and Wake Up work as they should.
enum AlarmLog {
    static let maxEntries = 40
    private static let key = "alarmLog"

    static var entries: [String] {
        DemoMode.defaults.stringArray(forKey: key) ?? []
    }

    static func clear() {
        DemoMode.defaults.removeObject(forKey: key)
    }

    static func add(_ event: String) {
        let time = Date.now.formatted(date: .abbreviated, time: .standard)
        let updated = ["\(time)  \(event)"] + entries
        DemoMode.defaults.set(Array(updated.prefix(maxEntries)), forKey: key)
    }
}
