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
    let matches: [Match]

    var body: some View {
        let numPerCol = 2
        let cols = (matches.count + numPerCol - 1) / numPerCol

        return HStack {
            ForEach(0..<cols, id: \.self) { col in
                VStack {
                    ForEach(0..<numPerCol, id: \.self) { row in
                        let index = col * numPerCol + row

                        if index < matches.count {
                            matchMarker(pegIndex: index)
                        }
                    }
                }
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
