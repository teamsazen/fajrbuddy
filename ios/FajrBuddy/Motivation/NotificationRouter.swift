import FajrBuddyCore
import UserNotifications

/// Shows the check-in notification even with the app open, and opens the question when it's tapped.
final class NotificationRouter: NSObject, UNUserNotificationCenterDelegate, Sendable {
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification) async -> UNNotificationPresentationOptions {
        [.banner, .sound, .list]
    }

    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse) async {
        guard let text = response.notification.request.content.userInfo[CheckInNotifier.dayKey] as? String,
              let day = LocalDate(parsing: text) else { return }
        await MainActor.run { AppModel.current?.openCheckIn(for: day) }
    }
}
