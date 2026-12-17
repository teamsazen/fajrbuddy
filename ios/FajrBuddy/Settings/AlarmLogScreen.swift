import SwiftUI

/// What the alarm did lately: Stop slid, Wake Up tapped, challenges opened and done.
struct AlarmLogScreen: View {
    @State private var entries = AlarmLog.entries

    var body: some View {
        List {
            if entries.isEmpty {
                ContentUnavailableView("Nothing yet", systemImage: "list.bullet.clipboard", description: Text("Use Test Alarm, then come back here to see what happened."))
            } else {
                ForEach(entries, id: \.self) { entry in
                    Text(entry)
                        .font(.footnote.monospaced())
                }
            }
        }
        .navigationTitle("Alarm Log")
        .refreshable(action: reload)
    }

    private func reload() async {
        entries = AlarmLog.entries
    }
}
