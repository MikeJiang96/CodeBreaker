//
//  MatchMarkers.swift
//  CodeBreaker
//
//  Created by Mike Jiang on 2026/1/8.
//

import SwiftUI

enum Match {
    case nomatch
    case exact
    case inexact
}

struct MatchMarkers: View {
    var matches: [Match]

    var body: some View {
        HStack {
            VStack {
                matchMarker(pegIndex: 0)
                matchMarker(pegIndex: 1)
            }
            VStack {
                matchMarker(pegIndex: 2)
                matchMarker(pegIndex: 3)
            }
        }
    }

    func matchMarker(pegIndex: Int) -> some View {
        let exactCount = matches.count { $0 == .exact }
        let foundCount = matches.count { $0 != .nomatch }

        return Circle()
            .fill(exactCount > pegIndex ? Color.primary : Color.clear)
            .strokeBorder(foundCount > pegIndex ? Color.primary : Color.clear, lineWidth: 2)
            .aspectRatio(1, contentMode: .fit)
    }
}

#Preview {
    MatchMarkers(matches: [.exact, .inexact, .nomatch, .exact])
}
