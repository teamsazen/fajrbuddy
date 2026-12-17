import Testing
@testable import FajrBuddyCore

struct FajrLogTests {
    let today = LocalDate(2026, 12, 17)

    func log(_ days: [(Int, Bool)]) -> FajrLog {
        var log = FajrLog()
        for (back, prayed) in days { log.record(prayed, on: today.minusDays(back)) }
        return log
    }

    @Test func currentStreakCountsBackFromToday() {
        #expect(log([(0, true), (1, true), (2, true), (3, false), (4, true)]).currentStreak(today: today) == 3)
    }

    @Test func todayNotAnsweredKeepsYesterdaysStreak() {
        #expect(log([(1, true), (2, true)]).currentStreak(today: today) == 2)
    }

    @Test func missedTodayEndsTheStreak() {
        #expect(log([(0, false), (1, true), (2, true)]).currentStreak(today: today) == 0)
    }

    @Test func aGapEndsTheStreak() {
        #expect(log([(0, true), (2, true), (3, true)]).currentStreak(today: today) == 1)
    }

    @Test func longestStreakAcrossMonthsAndYears() {
        var log = FajrLog()
        for back in 0..<20 { log.record(true, on: LocalDate(2027, 1, 5).minusDays(back)) }
        log.record(false, on: LocalDate(2027, 1, 6))
        log.record(true, on: LocalDate(2027, 1, 7))
        #expect(log.longestStreak == 20)
        #expect(log.totalPrayed == 21)
        #expect(log.totalMissed == 1)
    }

    @Test func prayedCountInTheLastDays() {
        #expect(log([(0, true), (1, false), (2, true), (8, true)]).prayedCount(lastDays: 7, today: today) == 2)
    }

    @Test func changingAnAnswerAndClearingIt() {
        var log = log([(0, false)])
        log.record(true, on: today)
        #expect(log.status(on: today) == true)
        log.clear(today)
        #expect(log.status(on: today) == nil)
    }

    @Test func datesRoundTrip() {
        #expect(LocalDate(parsing: "2026-02-09") == LocalDate(2026, 2, 9))
        #expect(LocalDate(parsing: LocalDate(2030, 11, 30).description) == LocalDate(2030, 11, 30))
        #expect(LocalDate(parsing: "nonsense") == nil)
    }

    @Test func mergingKeepsEveryDayAndTheOtherWins() {
        let here = log([(0, true), (1, false)])
        let cloud = log([(1, true), (2, true)])
        let merged = here.merging(cloud)
        #expect(merged.status(on: today) == true)
        #expect(merged.status(on: today.minusDays(1)) == true)
        #expect(merged.status(on: today.minusDays(2)) == true)
        #expect(merged.currentStreak(today: today) == 3)
    }
}
