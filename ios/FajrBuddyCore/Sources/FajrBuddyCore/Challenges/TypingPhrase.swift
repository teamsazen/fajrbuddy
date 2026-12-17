/// Phrases to type out exactly, to prove you're awake.
public enum TypingPhrase {
    public static let all = [
        "Prayer is better than sleep",
        "As-salatu khayrun min an-nawm",
        "I am awake and ready for Fajr",
        "SubhanAllah, Alhamdulillah, Allahu Akbar",
        "The two rakahs of Fajr are better than the world",
        "Alhamdulillah who gave us life after death",
    ]

    /// Whether [typed] matches [phrase], ignoring case, extra spaces and curly quotes.
    public static func matches(_ typed: String, _ phrase: String) -> Bool {
        normalized(typed) == normalized(phrase)
    }

    static func normalized(_ text: String) -> String {
        text.lowercased()
            .replacing("’", with: "'")
            .split(whereSeparator: \.isWhitespace)
            .joined(separator: " ")
    }
}
