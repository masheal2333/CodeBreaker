import SwiftUI

struct ContentView: View {
    @State private var game = CodeBreakerGame.randomGame()
    @State private var currentGuess: [Peg] = []
    private enum Layout {
        static let pegSpacing: CGFloat = 4
        static let outerSpacing: CGFloat = 6
        static let topSectionSpacing: CGFloat = 0
        static let listSpacing: CGFloat = 2
        static let guessButtonWidth: CGFloat = 60
        static let spacerMinHeight: CGFloat = 12
    }

    var body: some View {
        VStack(alignment: .center, spacing: Layout.outerSpacing) {
            topSection // 移除额外的frame约束
            historyList // 移除额外的frame约束
            Spacer(minLength: Layout.spacerMinHeight)
            Button("Restart") { restartGame() } // 移除额外的frame约束
        }
        .padding()
        .onAppear {
            if currentGuess.isEmpty {
                resetGuess()
            }
        }
    }

    // MARK: - Sections

    private var topSection: some View {
        VStack(alignment: .center, spacing: Layout.outerSpacing) {
            paletteGrid
                .frame(width: rowContainerWidth, alignment: .leading)
            guessInputRow
                .frame(width: rowContainerWidth, alignment: .leading)
        }
        .frame(maxWidth: .infinity, alignment: .center)
        .fixedSize(horizontal: false, vertical: true)
    }
    
    // MARK: - Palette

    private var paletteGrid: some View {
        HStack(spacing: Layout.pegSpacing) {
            HStack(spacing: Layout.pegSpacing) {
                ForEach(game.palette.prefix(game.pegCount), id: \.self) { peg in
                    Button {
                        addPeg(peg)
                    } label: {
                        PegView(peg: peg)
                    }
                }
            }
            .buttonStyle(.plain)
            .frame(width: pegRowWidth, alignment: .center)

            Color.clear
                .frame(width: markerColumnWidth)
        }
    }

    private var guessInputRow: some View {
        HStack(spacing: Layout.pegSpacing) {
            GuessRow(
                pegs: currentGuess,
                matches: [],
                onTap: nil,
                onPegTap: { index in
                    removePeg(at: index)
                },
                pegRowWidth: pegRowWidth,
                pegSpacing: Layout.pegSpacing
            )
            .frame(width: pegRowWidth, alignment: .center)

            Button("Guess") { submitGuess() }
                .lineLimit(1)
                .minimumScaleFactor(0.9)
                .frame(width: markerColumnWidth, alignment: .center)
        }
    }

    private var historyList: some View {
        ScrollView {
            VStack(alignment: .center, spacing: Layout.listSpacing) {
                ForEach(game.guesses.indices.reversed(), id: \.self) { index in
                    historyRow(for: index)
                }
            }
            .frame(width: rowContainerWidth, alignment: .leading)
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }

    private func historyRow(for index: Int) -> some View {
        HStack(spacing: Layout.pegSpacing) {
            GuessRow(
                pegs: game.guesses[index],
                matches: [],
                onTap: nil,
                onPegTap: nil,
                pegRowWidth: pegRowWidth,
                pegSpacing: Layout.pegSpacing
            )
            .frame(width: pegRowWidth, alignment: .center)
            MatchMarkers(matches: game.matches[index], pegCount: game.guesses[index].count)
                .frame(width: markerColumnWidth, alignment: .center)
        }
    }

    private var pegRowWidth: CGFloat {
        let count = CGFloat(game.pegCount)
        return count * PegView.size + max(0, count - 1) * Layout.pegSpacing
    }

    private var markerColumnWidth: CGFloat {
        max(MatchMarkers.columnWidth, Layout.guessButtonWidth)
    }

    private var rowContainerWidth: CGFloat {
        pegRowWidth + Layout.pegSpacing + markerColumnWidth
    }

    // MARK: - Game Actions

    private func resetGuess() {
        currentGuess = Array(repeating: "", count: game.pegCount)
    }

    private func addPeg(_ peg: Peg) {
        if let index = currentGuess.firstIndex(where: { $0.isEmpty }) {
            currentGuess[index] = peg
        }
    }

    private func removePeg(at index: Int) {
        guard currentGuess.indices.contains(index) else { return }
        currentGuess[index] = ""
    }

    private func submitGuess() {
        if game.submitGuess(currentGuess) {
            resetGuess()
        }
    }

    private func restartGame() {
        let pegCount = Int.random(in: CodeBreakerGame.pegRange)
        let mode: GameMode = Bool.random() ? .emojis : .colors
        game.restart(pegCount: pegCount, mode: mode)
        resetGuess()
    }
}

#Preview {
    ContentView()
}
