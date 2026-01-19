import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 6) {
            GuessRow(pegs: [.red, .green, .green, .yellow], matches: [.inexact, .exact, .exact, .exact])
            GuessRow(pegs: [.red, .blue, .red, .red], matches: [.inexact, .nomatch, .exact, .exact])
            GuessRow(pegs: [.red, .yellow, .blue, .green], matches: [.inexact, .inexact, .exact, .exact])
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
