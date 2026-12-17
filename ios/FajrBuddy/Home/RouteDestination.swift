import SwiftUI

/// The screen for each route.
struct RouteDestination: View {
    let route: Route

    var body: some View {
        switch route {
        case .settings: SettingsScreen()
        case .sound: SoundScreen()
        case .challenges: ChallengesScreen()
        case .streak: StreakScreen()
        case .alarmLog: AlarmLogScreen()
        }
    }
}
