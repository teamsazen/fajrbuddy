import FajrBuddyCore
import SwiftUI

/// The 3×3 grid of tiles for the memory challenge.
struct MemoryGrid: View {
    let lit: Int?
    let isEnabled: Bool
    let tap: (Int) -> Void

    private let columns = Array(repeating: GridItem(.flexible()), count: 3)

    var body: some View {
        LazyVGrid(columns: columns) {
            ForEach(0..<MemoryPattern.gridSize, id: \.self) { tile in
                Button {
                    tap(tile)
                } label: {
                    RoundedRectangle(cornerRadius: Theme.tileCornerRadius)
                        .fill(lit == tile ? AnyShapeStyle(.tint) : AnyShapeStyle(Theme.cardFill))
                        .aspectRatio(1, contentMode: .fit)
                        .animation(.easeOut(duration: 0.15), value: lit)
                }
                .buttonStyle(.plain)
                .disabled(!isEnabled)
                .accessibilityLabel("Tile \(tile + 1)")
            }
        }
        .frame(maxWidth: 360)
    }
}
