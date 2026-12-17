extension Optional {
    /// Lets an optional drive an alert: true while it holds a value; setting false clears it.
    var isPresent: Bool {
        get { self != nil }
        set { if !newValue { self = nil } }
    }
}
