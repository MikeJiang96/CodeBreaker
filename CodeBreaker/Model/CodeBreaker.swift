//
//  CodeBreaker.swift
//  CodeBreaker
//
//  Created by Mike Jiang on 2026/1/11.
//

import SwiftUI

typealias Peg = String

struct CodeBreaker {
    static let faceEmojiChoices: [String] = ["😀", "😉", "😛", "😰", "😎"]
    static let colorChoices: [String: Color] = [
        "red": Color.red,
        "green": Color.green,
        "blue": Color.blue,
        "yellow": Color.yellow,
        "orange": Color.orange,
    ]

    static func colorByName(color: String) -> Color {
        return colorChoices[color] ?? .clear
    }

    enum Theme: CaseIterable {
        case color
        case emoji
    }

    let theme: Theme
    let pegChoices: [Peg]

    var masterCode: Code
    var guess: Code
    var attempts = [Code]()

    struct InitParam {
        let pegSize: Int
        let theme: Theme
    }

    static func genInitParam() -> InitParam {
        return InitParam(
            pegSize: Int.random(in: 3...6),
            theme: Theme.allCases.randomElement() ?? .color
        )
    }

    init(initParam: InitParam = genInitParam()) {
        theme = initParam.theme

        masterCode = Code(kind: .master, size: initParam.pegSize)
        guess = Code(kind: .guess, size: initParam.pegSize)

        switch theme {
        case .color:
            pegChoices = Array(CodeBreaker.colorChoices.keys)
        case .emoji:
            pegChoices = CodeBreaker.faceEmojiChoices
        }

        masterCode.randomize(from: pegChoices)
        print(masterCode)
    }

    mutating func attemptGuess() {
        if !validGuess() {
            return
        }

        var attemp = guess

        attemp.kind = .attempt(attemp.match(against: masterCode))
        attempts.append(attemp)
    }

    func validGuess() -> Bool {
        if guess.pegs.allSatisfy({ $0 == Code.missing }) || attempts.contains(where: { $0.pegs == guess.pegs }) {
            return false
        }

        return true
    }

    mutating func changeGuessPeg(at index: Int) {
        let existingPeg = guess.pegs[index]

        if let indexOfExistingPegInPegChoices = pegChoices.firstIndex(of: existingPeg) {
            guess.pegs[index] = pegChoices[(indexOfExistingPegInPegChoices + 1) % pegChoices.count]
        } else {
            guess.pegs[index] = pegChoices.first ?? Code.missing
        }
    }
}

struct Code {
    var kind: Kind
    var pegs: [Peg]

    static let missing: Peg = " "

    enum Kind: Equatable {
        case master
        case guess
        case attempt([Match])
        case unknown
    }

    init(kind: Kind, size: Int) {
        self.kind = kind
        pegs = Array(repeating: Code.missing, count: size)
    }

    mutating func randomize(from pegChoices: [Peg]) {
        for index in pegs.indices {
            pegs[index] = pegChoices.randomElement() ?? Code.missing
        }
    }

    var matches: [Match] {
        switch kind {
        case .attempt(let matches):
            return matches
        default: return Array(repeating: .nomatch, count: pegs.count)
        }
    }

    func match(against otherCode: Code) -> [Match] {
        var results: [Match] = Array(repeating: .nomatch, count: pegs.count)
        var pegsToMatch = otherCode.pegs

        for index in pegs.indices.reversed() {
            if index < pegsToMatch.count && pegsToMatch[index] == pegs[index] {
                results[index] = .exact
                pegsToMatch.remove(at: index)
            }
        }

        for index in pegs.indices {
            if results[index] != .exact {
                if let matchIndex = pegsToMatch.firstIndex(of: pegs[index]) {
                    results[index] = .inexact
                    pegsToMatch.remove(at: matchIndex)
                }
            }
        }

        return results
    }
}
