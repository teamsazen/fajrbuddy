import SwiftUI

/// "None", or how many challenges are picked.
struct ChallengeCountText: View {
    let count: Int

    var body: some View {
        if count == 0 {
            Text("None")
        } else {
            Text("^[\(count) challenge](inflect: true)")
        }
    }
}
