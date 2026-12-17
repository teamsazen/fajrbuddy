import FajrBuddyCore
import SwiftUI

/// Picks the alarm time, from 15 minutes before Fajr up to sunrise.
/// Later mornings keep the same distance from Fajr, as Fajr moves through the year.
struct AlarmTimeSheet: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss

    let window: FajrWindow
    @State private var time: Date

    init(edit: AlarmEdit) {
        window = edit.window
        _time = State(initialValue: edit.time)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    DatePicker("Alarm Time", selection: $time, in: window.range, displayedComponents: .hourAndMinute)
                        .datePickerStyle(.wheel)
                        .labelsHidden()
                        .frame(maxWidth: .infinity)
                } footer: {
                    OffsetText(offsetMinutes: window.offsetMinutes(for: time))
                        .font(.subheadline)
                        .frame(maxWidth: .infinity)
                }

                Section {
                    LabeledContent("Fajr") {
                        Text(window.fajr, format: .dateTime.hour().minute())
                    }
                    LabeledContent("Sunrise") {
                        Text(window.sunrise, format: .dateTime.hour().minute())
                    }
                    Button("Ring at Fajr Time", systemImage: "sunrise", action: ringAtFajr)
                }
            }
            .navigationTitle("Alarm Time")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", systemImage: "xmark", action: cancel)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", systemImage: "checkmark", action: save)
                }
            }
        }
    }

    private func ringAtFajr() {
        time = window.fajr
    }

    private func cancel() {
        dismiss()
    }

    private func save() {
        model.setAlarmTime(time, in: window)
        dismiss()
    }
}
