import SwiftUI

struct PegView: View {
    let peg: Peg
    private enum Layout {
        static let size: CGFloat = 44
        static let emojiFontSize: CGFloat = 36
    }
    static let size: CGFloat = Layout.size

    var body: some View {
        if let color = Self.colorMap[peg] {
            RoundedRectangle(cornerRadius: 8)
                .fill(color)
                .frame(width: Layout.size, height: Layout.size)
        } else if peg.isEmpty {
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.secondary, lineWidth: 2)
                .frame(width: Layout.size, height: Layout.size)
        } else {
            Text(peg)
                .lineLimit(1)
                .minimumScaleFactor(9 / 120)
                .font(.system(size: Layout.emojiFontSize))
                .frame(width: Layout.size, height: Layout.size)
        }
    }

    static let colorMap: [Peg: Color] = [
        "red": .red,
        "green": .green,
        "blue": .blue,
        "yellow": .yellow,
        "orange": .orange,
        "purple": .purple
    ]
}
