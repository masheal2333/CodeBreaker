import Foundation

typealias Peg = String

enum GameMode: CaseIterable {
    case colors
    case emojis
}

struct CodeBreakerGame {
    // MARK: - Static Config

    static let pegRange = 3...6
    static let colorPalette: [Peg] = ["red", "green", "blue", "yellow", "orange", "purple"]
    static let emojiPalette: [Peg] = ["😀", "😇", "😎", "🤖", "👻", "🐶", "🐱", "🦊", "🐸", "🐼", "🦄", "🐝", "🐙", "🐳"]

    // MARK: - State

    let pegCount: Int
    let mode: GameMode
    let palette: [Peg]
    private(set) var secret: [Peg]
    private(set) var guesses: [[Peg]]
    private(set) var matches: [[Match]]

    var currentGamePegs: [Peg] {
        Array(Set(secret)).sorted()
    }

    // MARK: - Init & Restart

    init(pegCount: Int, mode: GameMode, palette: [Peg], secret: [Peg]? = nil) {
        self.pegCount = pegCount
        self.mode = mode
        self.palette = palette
        self.secret = secret ?? Self.makeSecret(pegCount: pegCount, palette: palette)
        self.guesses = []
        self.matches = []
    }

    static func randomGame() -> CodeBreakerGame {
        let pegCount = Int.random(in: pegRange)
        let mode: GameMode = Bool.random() ? .emojis : .colors
        let palette = mode == .colors ? colorPalette : emojiPalette
        return CodeBreakerGame(pegCount: pegCount, mode: mode, palette: palette)
    }

    mutating func restart(pegCount: Int, mode: GameMode) {
        let palette = mode == .colors ? Self.colorPalette : Self.emojiPalette
        self = CodeBreakerGame(pegCount: pegCount, mode: mode, palette: palette)
    }

    // MARK: - Gameplay

    mutating func submitGuess(_ guess: [Peg]) -> Bool {
        if isEmptyGuess(guess) || isDuplicate(guess) || isIncomplete(guess) || !isValidGuess(guess) { return false }
        let result = Self.computeMatches(secret: secret, guess: guess)
        guesses.append(guess)
        matches.append(result)
        return true
    }

    private func isEmptyGuess(_ guess: [Peg]) -> Bool {
        guess.allSatisfy { $0.isEmpty }
    }

    private func isIncomplete(_ guess: [Peg]) -> Bool {
        guess.contains { $0.isEmpty }
    }

    private func isDuplicate(_ guess: [Peg]) -> Bool {
        guesses.contains(guess)
    }

    private func isValidGuess(_ guess: [Peg]) -> Bool {
        guess.allSatisfy { palette.contains($0) }
    }

    // MARK: - Rules

    private static func makeSecret(pegCount: Int, palette: [Peg]) -> [Peg] {
        if pegCount <= palette.count {
            return Array(palette.shuffled().prefix(pegCount))
        }
        return (0..<pegCount).compactMap { _ in palette.randomElement() }
    }

    private static func computeMatches(secret: [Peg], guess: [Peg]) -> [Match] {
        var secretRemaining: [Peg] = []
        var guessRemaining: [Peg] = []
        var exact = 0
        
        for i in 0..<min(secret.count, guess.count) {
            if secret[i] == guess[i] {
                exact += 1
            } else {
                secretRemaining.append(secret[i])
                guessRemaining.append(guess[i])
            }
        }
        
        var secretCounts: [Peg: Int] = [:]
        var guessCounts: [Peg: Int] = [:]
        
        for peg in secretRemaining {
            secretCounts[peg, default: 0] += 1
        }
        
        for peg in guessRemaining {
            guessCounts[peg, default: 0] += 1
        }
        
        var inexact = 0
        for (peg, count) in guessCounts {
            inexact += min(count, secretCounts[peg, default: 0])
        }
        
        let total = secret.count
        let nomatch = max(0, total - exact - inexact)
        return Array(repeating: .exact, count: exact)
            + Array(repeating: .inexact, count: inexact)
            + Array(repeating: .nomatch, count: nomatch)
    }
}
