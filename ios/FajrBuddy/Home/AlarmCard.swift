import SwiftUI

/// The next alarm: where you are, the time, how it sits against Fajr, and the morning's track.
struct AlarmCard: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        @Bindable var model = model

        VStack(alignment: .leading) {
            HStack {
                LocationBadge(city: model.cityName, isLocating: model.isLocating)
                Spacer()
                Toggle("Fajr Alarm", isOn: $model.isAlarmOn)
                    .labelsHidden()
            }

            if let window = model.nextWindow, let time = model.nextAlarmTime {
                VStack(alignment: .leading) {
                    Text(time, format: .dateTime.hour().minute())
                        .font(Theme.timeFont)
                        .monospacedDigit()
                        .contentTransition(.numericText())
                    AlarmSubtitle(isToday: model.isNextAlarmToday, offsetMinutes: model.effectiveOffsetMinutes, isOn: model.isAlarmOn)
                }
                .foregroundStyle(model.isAlarmOn ? .primary : .secondary)
                .padding(.vertical)

                DawnTrack(window: window, alarm: time, isOn: model.isAlarmOn)
                    .padding(.bottom)

                MorningFigures(window: window)
            }
        }
        .card()
        .animation(.default, value: model.nextAlarmTime)
        .animation(.default, value: model.isAlarmOn)
    }
}
