import SwiftUI

enum PegColor: CaseIterable {
    case red, green, blue, yellow
    
    var color: Color {
        switch self {
        case .red: return .red
        case .green: return .green
        case .blue: return .blue
        case .yellow: return .yellow
        }
    }
}

struct Peg: View {
    let pegColor: PegColor
    
    var body: some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(pegColor.color)
            .frame(width: 50, height: 50)
    }
}
