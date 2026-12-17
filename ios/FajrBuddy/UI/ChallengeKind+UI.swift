import FajrBuddyCore
import Foundation

extension ChallengeKind {
    var title: LocalizedStringResource {
        switch self {
        case .math: "Math"
        case .steps: "Walk"
        case .shake: "Shake"
        case .photo: "Wudu Photo"
        case .quiz: "Quiz"
        case .typing: "Type a Phrase"
        case .memory: "Memory"
        }
    }

    var summary: LocalizedStringResource {
        switch self {
        case .math: "Solve a few sums."
        case .steps: "Get up and walk a number of steps."
        case .shake: "Shake your iPhone hard."
        case .photo: "Take a photo of a sink or tap, checked on your iPhone."
        case .quiz: "Answer questions, made by Apple Intelligence when it’s on."
        case .typing: "Type out a short phrase exactly."
        case .memory: "Repeat a pattern of lit tiles."
        }
    }

    var systemImage: String {
        switch self {
        case .math: "plus.forwardslash.minus"
        case .steps: "figure.walk"
        case .shake: "iphone.gen3.radiowaves.left.and.right"
        case .photo: "camera"
        case .quiz: "apple.intelligence"
        case .typing: "keyboard"
        case .memory: "square.grid.3x3"
        }
    }
}
