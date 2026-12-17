import FajrBuddyCore
import UserNotifications

/// The notification after Fajr that asks whether it was prayed; tapping it opens the question.
struct CheckInNotifier: Sendable {
    static let dayKey = "day"

    private var center: UNUserNotificationCenter { .current() }

    func requestAuthorization() async {
        _ = try? await center.requestAuthorization(options: [.alert, .sound, .badge])
    }

    /// Asks about [day] at [date], replacing any question already set for that day.
    func schedule(for day: LocalDate, at date: Date) async {
        let content = UNMutableNotificationContent()
        content.title = String(localized: "Did you pray Fajr?")
        content.body = String(localized: "Tap to mark this morning’s Fajr and keep your streak.")
        content.sound = .default
        content.interruptionLevel = .timeSensitive
        content.userInfo = [Self.dayKey: day.description]
        let seconds = max(date.timeIntervalSinceNow, 1)
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: seconds, repeats: false)
        let request = UNNotificationRequest(identifier: identifier(day), content: content, trigger: trigger)
        try? await center.add(request)
    }

    /// Takes away the question for [day] once it's answered.
    func cancel(for day: LocalDate) {
        center.removePendingNotificationRequests(withIdentifiers: [identifier(day)])
        center.removeDeliveredNotifications(withIdentifiers: [identifier(day)])
    }

    private func identifier(_ day: LocalDate) -> String { "checkin-\(day)" }
}
