import SwiftUI

struct MatchMarkers: View {
    let matches: [Match]
    let pegCount: Int
    private enum Layout {
        static let dotSize: CGFloat = 11
        static let dotSpacing: CGFloat = 4
    }
    static var columnWidth: CGFloat { Layout.dotSize * 2 + Layout.dotSpacing }

    var body: some View {
        VStack(spacing: Layout.dotSpacing) {
            ForEach(rows.indices, id: \.self) { rowIndex in
                HStack(spacing: Layout.dotSpacing) {
                    ForEach(rows[rowIndex].indices, id: \.self) { columnIndex in
                        let match = rows[rowIndex][columnIndex]
                        switch match {
                        case .exact:
                            Circle()
                                .fill(Color.black)
                                .frame(width: Layout.dotSize, height: Layout.dotSize)
                        case .inexact:
                            Circle()
                                .fill(Color.white)
                                .overlay(Circle().stroke(Color.black, lineWidth: 1))
                                .frame(width: Layout.dotSize, height: Layout.dotSize)
                        case .nomatch:
                            Color.clear
                                .frame(width: Layout.dotSize, height: Layout.dotSize)
                        }
                    }
                }
            }
        }
    }

    private var paddedMatches: [Match] {
        if pegCount <= 0 {
            return []
        }
        if matches.count == pegCount {
            return matches
        }
        if matches.count > pegCount {
            return Array(matches.prefix(pegCount))
        }
        return matches + Array(repeating: .nomatch, count: pegCount - matches.count)
    }

    private var rows: [[Match]] {
        let columns = 2
        let total = paddedMatches.count
        let rowCount = Int(ceil(Double(total) / Double(columns)))
        return (0..<rowCount).map { rowIndex in
            let start = rowIndex * columns
            let end = min(start + columns, total)
            return Array(paddedMatches[start..<end])
        }
    }

}
