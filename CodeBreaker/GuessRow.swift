//
//  GuessRow.swift
//  CodeBreaker
//
//  Created by Sheng Ma on 2026/1/21.
//
import SwiftUI

struct GuessRow: View {
    let pegs: [Peg]
    let matches: [Match]
    let onTap: (() -> Void)?
    let onPegTap: ((Int) -> Void)?
    let pegRowWidth: CGFloat
    let pegSpacing: CGFloat
    private enum Layout {
        static let pegSpacing: CGFloat = 6
    }
    
    var body: some View {
        pegStack
            .frame(width: pegRowWidth, alignment: .center)
        .contentShape(Rectangle())
        .onTapGesture {
            onTap?()
        }
    }

    private var pegStack: some View {
        HStack(spacing: pegSpacing) {
            ForEach(0..<pegs.count, id: \.self) { index in
                if let onPegTap = onPegTap {
                    Button {
                        onPegTap(index)
                    } label: {
                        PegView(peg: pegs[index])
                    }
                    .buttonStyle(.plain)
                } else {
                    PegView(peg: pegs[index])
                }
            }
        }
    }
}

#Preview {
    VStack(spacing: 6) {
        GuessRow(pegs: ["red", "green", "green", "yellow"], matches: [.inexact, .exact, .exact, .exact], onTap: nil, onPegTap: nil, pegRowWidth: 4 * PegView.size + 3 * 6, pegSpacing: 6)
        GuessRow(pegs: ["red", "blue", "red", "red"], matches: [.inexact, .nomatch, .exact, .exact], onTap: nil, onPegTap: nil, pegRowWidth: 4 * PegView.size + 3 * 6, pegSpacing: 6)
        GuessRow(pegs: ["red", "yellow", "blue", "green"], matches: [.inexact, .inexact, .exact, .exact], onTap: nil, onPegTap: nil, pegRowWidth: 4 * PegView.size + 3 * 6, pegSpacing: 6)
    }
    .padding()
}
