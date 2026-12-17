import SwiftUI

/// Setup until a location is known, then the alarm.
struct RootView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        @Bindable var model = model

        Group {
            if model.place == nil {
                SetupScreen()
            } else {
                HomeScreen()
            }
        }
        .alert("FajrBuddy", isPresented: $model.errorMessage.isPresent) {
        } message: {
            if let message = model.errorMessage {
                Text(message)
            }
        }
        .fullScreenCover(item: $model.wakeSession, content: ChallengeFlowScreen.init)
        .sheet(item: $model.checkIn, content: CheckInScreen.init)
        .task {
            await model.refresh()
        }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active { refresh() }
        }
    }

    private func refresh() {
        Task { await model.refresh() }
    }
}
