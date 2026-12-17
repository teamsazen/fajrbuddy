import SwiftUI

/// The next Fajr alarm at a glance; everything else is under More.
struct HomeScreen: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Theme.cardSpacing) {
                    AlarmCard()
                        .reveal()
                    if model.isAlarmBlocked {
                        AlarmBlockedCard()
                            .reveal(delay: 0.05)
                    }
                    if model.isTodayUnanswered {
                        CheckInPromptCard()
                            .reveal(delay: 0.1)
                            .transition(.scale(scale: 0.9).combined(with: .opacity))
                    }
                    StreakCard()
                        .reveal(delay: 0.15)
                    ChallengeSummaryCard()
                        .reveal(delay: 0.25)
                }
                .animation(.spring(duration: 0.5), value: model.isTodayUnanswered)
                .padding()
            }
            .background(Theme.page)
            .navigationTitle("FajrBuddy")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink(value: Route.settings) {
                        Label("More", systemImage: "ellipsis")
                    }
                }
            }
            .navigationDestination(for: Route.self, destination: RouteDestination.init)
        }
    }
}

#Preview {
    HomeScreen()
        .environment(AppModel())
}
