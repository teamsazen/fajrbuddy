import Foundation

/// Which Fajr alarms to schedule. Fajr moves a little every day, so the app
/// schedules one fixed alarm per morning for the days ahead and tops them up
/// whenever it runs.
public struct AlarmPlan: Sendable {
    /// How many mornings ahead are scheduled at a time.
    public static let daysAhead = 14

    public let coordinates: Coordinates
    public let method: FajrMethod
    public let offsetMinutes: Int
    public let zone: TimeZone

    public init(coordinates: Coordinates, method: FajrMethod, offsetMinutes: Int, zone: TimeZone) {
        self.coordinates = coordinates
        self.method = method
        self.offsetMinutes = offsetMinutes
        self.zone = zone
    }

    public func window(on day: LocalDate) -> FajrWindow {
        FajrWindow(day: day, coordinates: coordinates, method: method, zone: zone)
    }

    /// The windows of the mornings to schedule, starting with the next one
    /// whose alarm is still ahead of [now].
    public func upcomingWindows(from now: Date, count: Int = daysAhead) -> [FajrWindow] {
        let today = LocalDate.today(in: zone, now: now)
        var start = 0
        if window(on: today).alarmTime(offsetMinutes: offsetMinutes) <= now { start = 1 }
        return (start..<(start + count)).map { window(on: today.plusDays($0)) }
    }

    /// The next alarm's window.
    public func nextWindow(from now: Date) -> FajrWindow {
        upcomingWindows(from: now, count: 1)[0]
    }

    /// The times of the alarms to schedule.
    public func alarmTimes(from now: Date, count: Int = daysAhead) -> [Date] {
        upcomingWindows(from: now, count: count).map { $0.alarmTime(offsetMinutes: offsetMinutes) }
    }
}
