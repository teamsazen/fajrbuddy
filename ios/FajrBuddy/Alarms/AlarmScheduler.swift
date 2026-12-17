import AlarmKit
import SwiftUI

/// Puts FajrBuddy's alarms in AlarmKit, which rings them like the Clock app does: on the
/// Lock Screen, through Silent mode and Focus, at the iPhone's ringer and alarm volume.
struct AlarmScheduler: Sendable {
    /// How soon the alarm comes back after Stop when the challenges aren't done.
    static let reRingDelay: TimeInterval = 10
    /// While the challenges are open, the backup alarm is kept this far ahead, so it rings
    /// this soon after the app is closed.
    static let backupLead: TimeInterval = 60

    private var manager: AlarmManager { .shared }
    private let state = WakeState()

    var authorization: AlarmManager.AuthorizationState { manager.authorizationState }

    /// Asks for permission the first time; afterwards returns the answer given.
    func requestAuthorization() async -> AlarmManager.AuthorizationState {
        guard manager.authorizationState == .notDetermined else { return manager.authorizationState }
        return (try? await manager.requestAuthorization()) ?? .denied
    }

    // MARK: - Daily alarms

    /// Replaces the daily Fajr alarms with one at each of [times].
    func replaceDailyAlarms(with times: [Date], sound: AlarmSound, hasChallenges: Bool) async throws {
        cancelDailyAlarms()
        var ids: [UUID] = []
        for time in times {
            let id = UUID()
            _ = try await manager.schedule(id: id, configuration: configuration(id: id, at: time, sound: sound, hasChallenges: hasChallenges))
            ids.append(id)
        }
        state.dailyAlarmIDs = ids
    }

    func cancelDailyAlarms() {
        cancel(state.dailyAlarmIDs)
        state.dailyAlarmIDs = []
    }

    // MARK: - Coming back until the challenges are done

    /// Rings again after [delay], unless it has already come back too often.
    /// A test alarm's comeback is a test alarm too.
    func scheduleReRing(after delay: TimeInterval, sound: AlarmSound, isTest: Bool) async throws {
        guard state.reRingCount < WakeState.maxReRings else { return }
        let id = UUID()
        _ = try await manager.schedule(id: id, configuration: configuration(id: id, at: .now.addingTimeInterval(delay), sound: sound, hasChallenges: true))
        if isTest {
            state.testAlarmIDs += [id]
        } else {
            state.reRingIDs += [id]
        }
        state.reRingCount += 1
    }

    /// Moves the backup alarm to [delay] from now. Called over and over while the
    /// challenges are open, so it only rings once the app stops calling.
    func pushBackup(in delay: TimeInterval, sound: AlarmSound, isTest: Bool) async throws {
        if let old = state.backupAlarmID {
            try? manager.cancel(id: old)
        }
        let id = UUID()
        _ = try await manager.schedule(id: id, configuration: configuration(id: id, at: .now.addingTimeInterval(delay), sound: sound, hasChallenges: true))
        state.backupAlarmID = id
        if isTest {
            state.testAlarmIDs += [id]
        }
    }

    /// Cancels every comeback, real and test, and the backup.
    func cancelReRings() {
        cancel(state.reRingIDs + state.testAlarmIDs + [state.backupAlarmID].compactMap(\.self))
        state.reRingIDs = []
        state.testAlarmIDs = []
        state.backupAlarmID = nil
    }

    /// Whether any FajrBuddy alarm is ringing right now.
    var isRinging: Bool { ringingAlarmID != nil }

    /// The FajrBuddy alarm ringing right now, if any.
    var ringingAlarmID: UUID? {
        ((try? manager.alarms) ?? []).first { $0.state == .alerting }?.id
    }

    /// Silences anything ringing now.
    func stopRinging() {
        for alarm in (try? manager.alarms) ?? [] where alarm.state == .alerting {
            try? manager.stop(id: alarm.id)
        }
    }

    // MARK: - Test

    /// Rings in [delay] seconds with the current sound and challenges, to try them out.
    func scheduleTest(in delay: TimeInterval, sound: AlarmSound, hasChallenges: Bool) async throws {
        cancel(state.testAlarmIDs)
        let id = UUID()
        _ = try await manager.schedule(id: id, configuration: configuration(id: id, at: .now.addingTimeInterval(delay), sound: sound, hasChallenges: hasChallenges))
        state.testAlarmIDs = [id]
    }

    // MARK: - Configuration

    private func cancel(_ ids: [UUID]) {
        for id in ids {
            try? manager.cancel(id: id)
        }
    }

    /// With challenges, the alert gets a Wake Up button that opens them; Stop alone
    /// only quiets the alarm for a few seconds.
    private func configuration(id: UUID, at time: Date, sound: AlarmSound, hasChallenges: Bool) -> AlarmManager.AlarmConfiguration<FajrAlarmMetadata> {
        let alert = if hasChallenges {
            AlarmPresentation.Alert(
                title: "Time for Fajr",
                secondaryButton: AlarmButton(text: "Wake Up", textColor: .white, systemImageName: "sun.horizon.fill"),
                secondaryButtonBehavior: .custom
            )
        } else {
            AlarmPresentation.Alert(title: "Time for Fajr")
        }
        let attributes = AlarmAttributes<FajrAlarmMetadata>(presentation: AlarmPresentation(alert: alert), tintColor: .accentColor)
        return .alarm(
            schedule: .fixed(time),
            attributes: attributes,
            stopIntent: StopAlarmIntent(alarmID: id),
            secondaryIntent: hasChallenges ? WakeUpIntent(alarmID: id) : nil,
            sound: sound.alertSound
        )
    }
}
