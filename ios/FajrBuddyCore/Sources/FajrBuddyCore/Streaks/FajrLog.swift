/// Which mornings Fajr was prayed or missed, and the streaks they make.
public struct FajrLog: Codable, Equatable, Sendable {
    /// "2026-12-17": true when prayed, false when missed. Days with no answer aren't here.
    public private(set) var entries: [String: Bool]

    public init(entries: [String: Bool] = [:]) {
        self.entries = entries
    }

    public mutating func record(_ prayed: Bool, on day: LocalDate) {
        entries[day.description] = prayed
    }

    public mutating func clear(_ day: LocalDate) {
        entries[day.description] = nil
    }

    /// Every day answered in either log; where both answered, [other]'s answer wins.
    /// Used to bring together the logs on this iPhone and in iCloud.
    public func merging(_ other: FajrLog) -> FajrLog {
        FajrLog(entries: entries.merging(other.entries) { _, theirs in theirs })
    }

    /// true prayed, false missed, nil not answered.
    public func status(on day: LocalDate) -> Bool? {
        entries[day.description]
    }

    /// Prayed days in a row up to today. Today not answered yet doesn't break it:
    /// the streak then runs up to yesterday.
    public func currentStreak(today: LocalDate) -> Int {
        var day = status(on: today) == nil ? today.minusDays(1) : today
        var count = 0
        while status(on: day) == true {
            count += 1
            day = day.minusDays(1)
        }
        return count
    }

    /// The most prayed days ever in a row.
    public var longestStreak: Int {
        let prayed = entries.compactMap { $0.value ? LocalDate(parsing: $0.key)?.epochDay : nil }.sorted()
        var longest = 0
        var run = 0
        var previous: Int?
        for day in prayed {
            run = (previous.map { day == $0 + 1 } ?? false) ? run + 1 : 1
            longest = max(longest, run)
            previous = day
        }
        return longest
    }

    public var totalPrayed: Int { entries.values.count { $0 } }

    public var totalMissed: Int { entries.values.count { !$0 } }

    /// Prayed days among the last [days] days, today included.
    public func prayedCount(lastDays days: Int, today: LocalDate) -> Int {
        (0..<days).count { status(on: today.minusDays($0)) == true }
    }
}
