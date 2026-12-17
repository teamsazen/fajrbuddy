import AlarmKit
import AppIntents

/// The alarm's Wake Up button: opens FajrBuddy at the challenges. The alarm is left
/// ringing; only finishing the challenges silences it (see WakeAlarmKeeper).
struct WakeUpIntent: LiveActivityIntent {
    static let title: LocalizedStringResource = "Wake Up"
    static let supportedModes: IntentModes = .foreground(.immediate)

    @Parameter(title: "Alarm ID")
    var alarmID: String

    init() {}

    init(alarmID: UUID) {
        self.alarmID = alarmID.uuidString
    }

    func perform() async throws -> some IntentResult {
        let state = WakeState()
        let isTest = state.isTest(alarmID)
        AlarmLog.add("Wake Up tapped on \(isTest ? "test" : "Fajr") alarm")
        state.markPending(isTest: isTest)
        // iOS opens the app before running this, so the app may already have looked
        // for a wake-up and found none: tell it directly.
        await MainActor.run { AppModel.current?.alarmDidWake() }
        return .result()
    }
}
