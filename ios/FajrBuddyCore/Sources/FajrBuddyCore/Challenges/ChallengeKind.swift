/// The things that must be done before the Fajr alarm goes quiet.
/// Any number can be picked; they are done one after another, in this order.
public enum ChallengeKind: String, CaseIterable, Identifiable, Codable, Sendable {
    case math
    case steps
    case shake
    case photo
    case quiz
    case typing
    case memory

    public var id: Self { self }

    /// Kept in UserDefaults as one comma-separated string.
    public static func decode(_ stored: String?) -> [ChallengeKind] {
        guard let stored else { return [.math] }
        let picked = Set(stored.split(separator: ",").compactMap { ChallengeKind(rawValue: String($0)) })
        return allCases.filter(picked.contains)
    }

    public static func encode(_ kinds: [ChallengeKind]) -> String {
        kinds.map(\.rawValue).joined(separator: ",")
    }
}
