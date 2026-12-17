/// What the photo challenge accepts: labels from the on-device image classifier that
/// mean a sink, tap or bathroom, the place for wudu.
public enum PhotoCheck {
    static let wuduWords = ["sink", "faucet", "tap", "washbasin", "basin", "bathroom", "washroom", "shower", "bathtub", "toilet", "lavatory"]
    public static let minimumConfidence: Float = 0.15

    /// Whether any (label, confidence) pair shows a wudu spot.
    public static func isWuduSpot(_ labels: [(identifier: String, confidence: Float)]) -> Bool {
        labels.contains { label in
            label.confidence >= minimumConfidence
                && wuduWords.contains { label.identifier.lowercased().contains($0) }
        }
    }
}
