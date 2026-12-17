import Foundation
import Testing
@testable import FajrBuddyCore

struct AlarmPlanTests {
    let zone = TimeZone(identifier: "Asia/Karachi")!
    var plan: AlarmPlan { AlarmPlan(coordinates: Coordinates(24.8607, 67.0011), method: .karachi, offsetMinutes: 0, zone: zone) }

    @Test func startsTodayBeforeFajr() {
        let today = LocalDate(2026, 12, 17)
        let midnight = Date(timeIntervalSince1970: Double(today.atStartOfDay.epochMillis(zone: zone)) / 1000)
        let windows = plan.upcomingWindows(from: midnight)
        #expect(windows.count == AlarmPlan.daysAhead)
        #expect(windows.first?.day == today)
        #expect(windows.last?.day == today.plusDays(AlarmPlan.daysAhead - 1))
    }

    @Test func startsTomorrowOnceTodaysAlarmHasPassed() {
        let today = LocalDate(2026, 12, 17)
        let noon = Date(timeIntervalSince1970: Double(today.atTime(12, 0).epochMillis(zone: zone)) / 1000)
        #expect(plan.nextWindow(from: noon).day == today.plusDays(1))
        #expect(plan.alarmTimes(from: noon).allSatisfy { $0 > noon })
    }

    @Test func alarmsAreOneMorningApart() {
        let times = plan.alarmTimes(from: Date(timeIntervalSince1970: 1_797_000_000))
        for (earlier, later) in zip(times, times.dropFirst()) {
            let gap = later.timeIntervalSince(earlier)
            #expect(gap > 23 * 3600 && gap < 25 * 3600)
        }
    }
}
