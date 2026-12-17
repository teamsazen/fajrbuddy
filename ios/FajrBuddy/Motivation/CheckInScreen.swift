import FajrBuddyCore
import SwiftUI

/// "Did you pray Fajr?", then encouragement either way: a celebration for prayed,
/// and for missed, a gentle push to pray it now and a plan for tomorrow.
struct CheckInScreen: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    let day: LocalDate
    @State private var answer: Bool?
    /// The streak before answering, to count up from.
    @State private var streakBefore = 0

    init(checkIn: CheckIn) {
        day = checkIn.day
        _answer = State(initialValue: checkIn.answer)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                switch answer {
                case nil:
                    CheckInQuestion(day: day, answer: record)
                        .transition(.opacity)
                case true?:
                    PrayedView(streakBefore: streakBefore, done: close)
                        .transition(.opacity.combined(with: .scale(scale: 0.95)))
                case false?:
                    MissedView(done: close)
                        .transition(.opacity.combined(with: .scale(scale: 0.95)))
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Theme.page)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close", systemImage: "xmark", action: close)
                }
            }
        }
        .onAppear(perform: recordGivenAnswer)
        .sensoryFeedback(.success, trigger: answer == true)
    }

    /// An answer given on Home is recorded when this opens.
    private func recordGivenAnswer() {
        streakBefore = model.currentStreak
        if let answer { model.record(answer, on: day) }
    }

    private func record(_ prayed: Bool) {
        streakBefore = model.currentStreak
        model.record(prayed, on: day)
        withAnimation(.spring(duration: 0.5)) {
            answer = prayed
        }
    }

    private func close() {
        dismiss()
    }
}
