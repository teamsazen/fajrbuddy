import FajrBuddyCore
import ImageIO
import UIKit
import Vision

/// Looks at a photo with the iPhone's own image classifier, offline, for a sink or tap.
enum PhotoChecker {
    static func isWuduSpot(_ image: UIImage) async -> Bool {
        guard let cgImage = image.cgImage else { return false }
        let observations = (try? await ClassifyImageRequest().perform(on: cgImage, orientation: orientation(of: image))) ?? []
        return PhotoCheck.isWuduSpot(observations.map { ($0.identifier, $0.confidence) })
    }

    private static func orientation(of image: UIImage) -> CGImagePropertyOrientation {
        switch image.imageOrientation {
        case .up: .up
        case .down: .down
        case .left: .left
        case .right: .right
        case .upMirrored: .upMirrored
        case .downMirrored: .downMirrored
        case .leftMirrored: .leftMirrored
        case .rightMirrored: .rightMirrored
        @unknown default: .up
        }
    }
}
