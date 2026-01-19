import SwiftUI

struct MatchMarkers: View {
    let matches: [Match]

    var body: some View {
        VStack(spacing: 4) {
            ForEach(rows.indices, id: \.self) { rowIndex in
                HStack(spacing: 4) {
                    ForEach(rows[rowIndex].indices, id: \.self) { columnIndex in
                        let match = rows[rowIndex][columnIndex]
                        Circle()
                            .fill(fillColor(for: match))
                            .overlay(Circle().stroke(.black, lineWidth: 1.5))
                            .frame(width: 14, height: 14)
                    }
                }
            }
        }
    }

    private var rows: [[Match]] {
        let padded = matches + Array(repeating: .nomatch, count: matches.count % 2)
        return stride(from: 0, to: padded.count, by: 2).map {
            Array(padded[$0..<min($0 + 2, padded.count)])
        }
    }

    private func fillColor(for match: Match) -> Color {
        switch match {
        case .exact: return .black
        case .inexact: return .white
        case .nomatch: return .clear
        }
    }
}

struct GuessRow: View {
    let pegs: [PegColor]
    let matches: [Match]
    
    var body: some View {
        HStack(spacing: 6) {
            ForEach(0..<pegs.count, id: \.self) { index in
                Peg(pegColor: pegs[index])
            }
            MatchMarkers(matches: matches)
        }
    }
}

#Preview {
    VStack(spacing: 6) {
        GuessRow(pegs: [.red, .green, .green, .yellow], matches: [.inexact, .exact, .exact, .exact])
        GuessRow(pegs: [.red, .blue, .red, .red], matches: [.inexact, .nomatch, .exact, .exact])
        GuessRow(pegs: [.red, .yellow, .blue, .green], matches: [.inexact, .inexact, .exact, .exact])
    }
    .padding()
}
