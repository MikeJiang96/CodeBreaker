//
//  CodeBreaker.swift
//  CodeBreaker
//
//  Created by Mike Jiang on 2026/1/11.
//

import SwiftUI

typealias Peg = Color

struct CodeBreaker {
    let pegChoices: [Peg]

    var masterCode = Code(kind: .master)
    var guess = Code(kind: .guess)
    var attempts = [Code]()

    init(pegChoices: [Peg] = [.red, .green, .blue, .yellow]) {
        self.pegChoices = pegChoices

        masterCode.randomize(from: pegChoices)
        print(masterCode)
    }

    mutating func attemptGuess() {
        var attemp = guess

        attemp.kind = .attempt(attemp.match(against: masterCode))
        attempts.append(attemp)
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
    var pegs: [Peg] = Array(repeating: Code.missing, count: 4)

    static let missing: Peg = .clear

    enum Kind: Equatable {
        case master
        case guess
        case attempt([Match])
        case unknown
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
