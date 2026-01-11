//
//  ContentView.swift
//  CodeBreaker
//
//  Created by Mike Jiang on 2026/1/8.
//

import SwiftUI

struct CodeBreakerView: View {
    @State
    var game = CodeBreaker()

    var body: some View {
        VStack {
            view(for: game.masterCode)

            ScrollView {
                view(for: game.guess)

                ForEach(game.attempts.indices.reversed(), id: \.self) { index in
                    view(for: game.attempts[index])
                }
            }

            restartButton
        }
        .padding()
    }

    var guessButton: some View {
        Button("Guess") {
            withAnimation {
                game.attemptGuess()
            }
        }
        .font(.system(size: 80))
        .minimumScaleFactor(0.1)
    }

    var restartButton: some View {
        Button("Restart") {
            withAnimation {
                game = CodeBreaker()
            }
        }
        .font(.system(size: 30))
    }

    func view(for code: Code) -> some View {
        return HStack {
            ForEach(code.pegs.indices, id: \.self) { index in
                let peg = code.pegs[index]

                if game.theme == .color {
                    RoundedRectangle(cornerRadius: 10)
                        .overlay {
                            if peg == Code.missing {
                                RoundedRectangle(cornerRadius: 10)
                                    .strokeBorder(Color.gray)
                            }
                        }
                        .contentShape(Rectangle())
                        .aspectRatio(1, contentMode: .fit)
                        .foregroundStyle(CodeBreaker.colorByName(color: peg))
                        .onTapGesture {
                            if code.kind == .guess {
                                game.changeGuessPeg(at: index)
                            }
                        }
                } else {
                    Circle()
                        .fill(Color.clear)
                        .strokeBorder(peg == Code.missing ? Color.primary : Color.clear)
                        .aspectRatio(1, contentMode: .fit)
                        .overlay {
                            Text(peg)
                                .font(.system(size: 120))
                                .minimumScaleFactor(9 / 120)
                        }
                        .onTapGesture {
                            if code.kind == .guess {
                                game.changeGuessPeg(at: index)
                            }
                        }
                }
            }

            MatchMarkers(matches: code.matches)
                .overlay {
                    if code.kind == .guess {
                        guessButton
                    }
                }
        }
    }
}

#Preview {
    CodeBreakerView()
}
