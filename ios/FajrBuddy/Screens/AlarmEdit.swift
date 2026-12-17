import FajrBuddyCore
import Foundation

/// The morning being edited in the alarm time sheet, and the time it starts on.
struct AlarmEdit: Identifiable {
    let window: FajrWindow
    let time: Date

    var id: LocalDate { window.day }
}
