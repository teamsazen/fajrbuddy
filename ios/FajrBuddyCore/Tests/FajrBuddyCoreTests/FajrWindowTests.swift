import Foundation
import Testing
@testable import FajrBuddyCore

struct FajrWindowTests {
    let karachi = Coordinates(24.8607, 67.0011)
    let zone = TimeZone(identifier: "Asia/Karachi")!

    /// The same Fajr and sunrise as Rafeeq's PrayerTimes for the same place and method.
    @Test func matchesRafeeqTimes() {
        let day = LocalDate(2026, 12, 17)
        let window = FajrWindow(day: day, coordinates: karachi, method: .karachi, zone: zone)
        let times = PrayerTimes(karachi, day, CalculationMethod.karachi.parameters().with(madhab: .hanafi, rule: .twilightAngle), zone: zone)
        #expect(window.fajr.timeIntervalSince1970 * 1000 == Double(times.fajr))
        #expect(window.sunrise.timeIntervalSince1970 * 1000 == Double(times.sunrise))
        #expect(window.fajr < window.sunrise)
    }

    @Test func windowStartsFifteenMinutesBeforeFajrAndEndsAtSunrise() {
        let window = FajrWindow(day: LocalDate(2026, 12, 17), coordinates: karachi, method: .karachi, zone: zone)
        #expect(window.fajr.timeIntervalSince(window.earliest) == 15 * 60)
        #expect(window.latest == window.sunrise)
    }

    @Test func alarmTimeStaysInsideTheWindow() {
        let fajr = Date(timeIntervalSince1970: 1_000_000)
        let window = FajrWindow(day: LocalDate(2026, 1, 1), fajr: fajr, sunrise: fajr.addingTimeInterval(90 * 60))
        #expect(window.alarmTime(offsetMinutes: 0) == fajr)
        #expect(window.alarmTime(offsetMinutes: 20) == fajr.addingTimeInterval(20 * 60))
        #expect(window.alarmTime(offsetMinutes: -60) == window.earliest)
        #expect(window.alarmTime(offsetMinutes: 200) == window.sunrise)
    }

    @Test func offsetRoundTrips() {
        let fajr = Date(timeIntervalSince1970: 1_000_000)
        let window = FajrWindow(day: LocalDate(2026, 1, 1), fajr: fajr, sunrise: fajr.addingTimeInterval(90 * 60))
        #expect(window.offsetMinutes(for: fajr.addingTimeInterval(-10 * 60)) == -10)
        #expect(window.offsetMinutes(for: fajr.addingTimeInterval(45 * 60)) == 45)
        #expect(window.offsetMinutes(for: fajr.addingTimeInterval(-3 * 3600)) == -15)
    }
}
