import FajrBuddyCore

/// Asking whether Fajr was prayed on a morning; [answer] is set when it was
/// already given (from the buttons on Home).
struct CheckIn: Identifiable {
    let day: LocalDate
    var answer: Bool?

    var id: LocalDate { day }
}
