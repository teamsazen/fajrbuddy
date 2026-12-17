import FajrBuddyCore
import SwiftUI

/// Picks the challenges that turn the alarm off, and how hard they are.
struct ChallengesScreen: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        @Bindable var model = model

        List {
            Section {
                ForEach(ChallengeKind.allCases) { kind in
                    Toggle(isOn: $model[challenge: kind]) {
                        Label {
                            VStack(alignment: .leading) {
                                Text(kind.title)
                                Text(kind.summary)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        } icon: {
                            Image(systemName: kind.systemImage)
                                .foregroundStyle(.tint)
                        }
                    }
                }
            } header: {
                Text("Turn the alarm off by")
            } footer: {
                Text("Pick as many as you like; they come one after another. Until they’re done, Stop only quiets the alarm for a few seconds, the sound keeps playing through the challenges, and leaving the app brings the alarm back within a minute. With none picked, Stop turns it off.")
            }

            Section {
                Picker("Difficulty", selection: $model.difficulty) {
                    ForEach(Difficulty.allCases) { difficulty in
                        Text(difficulty.title).tag(difficulty)
                    }
                }
                .pickerStyle(.segmented)
                .listRowBackground(Color.clear)
                .listRowInsets(EdgeInsets())
            } header: {
                Text("Difficulty")
            }

            Section {
                Button("Try the Challenges", systemImage: "play.fill", action: model.startPractice)
                    .disabled(model.challenges.isEmpty)
            }
        }
        .navigationTitle("Challenges")
    }
}
