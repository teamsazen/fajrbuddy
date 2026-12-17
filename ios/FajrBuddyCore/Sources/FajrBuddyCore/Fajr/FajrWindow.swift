import Foundation

/// One morning's Fajr and sunrise, and the times the alarm may ring that morning:
/// from a little before Fajr up to sunrise.
public struct FajrWindow: Equatable, Sendable {
    /// How long before Fajr the alarm may be set.
    public static let leadMinutes = 15

    public let day: LocalDate
    public let fajr: Date
    public let sunrise: Date

    public init(day: LocalDate, fajr: Date, sunrise: Date) {
        self.day = day
        self.fajr = fajr
        self.sunrise = sunrise
    }

    /// Fajr and sunrise on [day] at [coordinates], in [zone].
    public init(day: LocalDate, coordinates: Coordinates, method: FajrMethod, zone: TimeZone) {
        let times = PrayerTimes(coordinates, day, method.parameters, zone: zone)
        self.init(
            day: day,
            fajr: Date(timeIntervalSince1970: Double(times.fajr) / 1000),
            sunrise: Date(timeIntervalSince1970: Double(times.sunrise) / 1000)
        )
    }

    /// The earliest time the alarm may ring.
    public var earliest: Date { fajr.addingTimeInterval(Double(-Self.leadMinutes * 60)) }

    /// The latest time the alarm may ring.
    public var latest: Date { sunrise }

    public var range: ClosedRange<Date> { earliest...latest }

    /// The alarm time for [offsetMinutes] after Fajr (negative is before),
    /// kept inside this morning's window.
    public func alarmTime(offsetMinutes: Int) -> Date {
        let wanted = fajr.addingTimeInterval(Double(offsetMinutes * 60))
        return min(max(wanted, earliest), latest)
    }

    /// The offset from Fajr, in whole minutes, of [time] once kept inside the window.
    public func offsetMinutes(for time: Date) -> Int {
        let kept = min(max(time, earliest), latest)
        return Int((kept.timeIntervalSince(fajr) / 60).rounded())
    }
}
