import FajrBuddyCore
import SwiftUI

/// Everything that can be changed, as a native settings list like Rafeeq's.
struct SettingsScreen: View {
    @Environment(AppModel.self) private var model
    @State private var edit: AlarmEdit?
    @State private var testSet = false
    @State private var isClearing = false

    var body: some View {
        @Bindable var model = model

        List {
            Section {
                Button(action: changeTime) {
                    SettingsRowLabel(title: "Alarm Time", systemImage: "alarm") {
                        if let time = model.nextAlarmTime {
                            Text(time, format: .dateTime.hour().minute())
                        }
                    }
                }
                .disabled(model.nextWindow == nil)

                NavigationLink(value: Route.sound) {
                    SettingsRowLabel(title: "Sound", systemImage: "speaker.wave.2") {
                        Text(model.sound.title)
                    }
                }

                NavigationLink(value: Route.challenges) {
                    SettingsRowLabel(title: "Challenges", systemImage: "figure.walk.motion") {
                        ChallengeCountText(count: model.challenges.count)
                    }
                }

                Button(action: testAlarm) {
                    SettingsRowLabel(title: "Test Alarm", systemImage: "bell.badge") {
                        if testSet {
                            Text("Rings in 10 seconds")
                        }
                    }
                }
            } header: {
                Text("Alarm")
            } footer: {
                Text("The alarm plays at your iPhone’s ringer and alarm volume, even on Silent.")
            }

            Section {
                Button(action: locate) {
                    SettingsRowLabel(title: "Location", systemImage: "location") {
                        if model.isLocating {
                            ProgressView()
                        } else if let city = model.cityName {
                            Text(city)
                        } else {
                            Text("Update")
                        }
                    }
                }
                .disabled(model.isLocating)

                Picker(selection: $model.method) {
                    ForEach(FajrMethod.allCases) { method in
                        Text(method.title).tag(method)
                    }
                } label: {
                    SettingsRowLabel(title: "Calculation Method", systemImage: "function")
                } currentValueLabel: {
                    Text(model.method.shortTitle)
                }
                .pickerStyle(.navigationLink)
            } header: {
                Text("Prayer Time")
            } footer: {
                Text("FajrBuddy finds your location each time you open it and works out Fajr and sunrise for where you are.")
            }

            Section("About") {
                NavigationLink(value: Route.alarmLog) {
                    SettingsRowLabel(title: "Alarm Log", systemImage: "list.bullet.clipboard")
                }
                SettingsRowLabel(title: "Version", systemImage: "info.circle") {
                    Text(Self.version)
                }
            }

            Section {
                Button("Clear All Data", systemImage: "trash", role: .destructive, action: askToClear)
                    .foregroundStyle(.red)
            } footer: {
                Text("Your streak and settings are saved in iCloud, so they come back if you reinstall FajrBuddy or use a new iPhone.")
            }
        }
        .navigationTitle("Settings")
        .sheet(item: $edit, content: AlarmTimeSheet.init)
        .sheet(isPresented: $isClearing) {
            ClearDataSheet()
        }
    }

    private static var version: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? ""
    }

    private func changeTime() {
        guard let window = model.nextWindow, let time = model.nextAlarmTime else { return }
        edit = AlarmEdit(window: window, time: time)
    }

    private func askToClear() {
        isClearing = true
    }

    private func locate() {
        Task { await model.locate() }
    }

    private func testAlarm() {
        Task {
            await model.testAlarm()
            testSet = true
            try? await Task.sleep(for: .seconds(10))
            testSet = false
        }
    }
}
