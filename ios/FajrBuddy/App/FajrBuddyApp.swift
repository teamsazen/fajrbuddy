import SwiftUI
import UserNotifications

@main
struct FajrBuddyApp: App {
    @State private var model = AppModel()
    private let notificationRouter = NotificationRouter()

    init() {
        UNUserNotificationCenter.current().delegate = notificationRouter
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(model)
        }
        .backgroundTask(.appRefresh(AppModel.refreshTaskID)) {
            await model.refresh()
        }
    }
}
