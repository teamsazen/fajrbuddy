import AlarmKit
import AppIntents
import FajrBuddyCore

/// The alarm's Stop. With challenges picked and not yet done, the alarm comes back
/// seconds later: only finishing the challenges keeps it quiet. Test alarms do the same.
struct StopAlarmIntent: LiveActivityIntent {
    static let title: LocalizedStringResource = "Stop Alarm"
    static let supportedModes: IntentModes = .background

    @Parameter(title: "Alarm ID")
    var alarmID: String

    init() {}

    init(alarmID: UUID) {
        self.alarmID = alarmID.uuidString
    }

    func perform() async throws -> some IntentResult {
        let state = WakeState()
        let preferences = Preferences()
        let isTest = state.isTest(alarmID)
        AlarmLog.add("Stop slid on \(isTest ? "test" : "Fajr") alarm")
        guard !preferences.challenges.isEmpty else { return .result() }
        if !isTest, state.isCompleted(on: LocalDate.today()) { return .result() }
        state.markPending(isTest: isTest)
        do {
            try await AlarmScheduler().scheduleReRing(after: AlarmScheduler.reRingDelay, sound: preferences.sound, isTest: isTest)
            AlarmLog.add("Rings again in \(Int(AlarmScheduler.reRingDelay)) s")
        } catch {
            AlarmLog.add("Couldn’t ring again: \(error.localizedDescription)")
        }
        return .result()
    }
}
