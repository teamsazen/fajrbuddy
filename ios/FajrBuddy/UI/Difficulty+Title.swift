import FajrBuddyCore
import Foundation

extension Difficulty {
    var title: LocalizedStringResource {
        switch self {
        case .easy: "Easy"
        case .normal: "Normal"
        case .hard: "Hard"
        }
    }
}
