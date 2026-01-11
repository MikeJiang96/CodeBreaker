//
//  MatchMarkersPreview.swift
//  CodeBreaker
//
//  Created by Mike Jiang on 2026/1/8.
//

import SwiftUI

struct MatchMarkersPreview: View {
    let matches: [Match]

    var body: some View {
        HStack {
            dummyPegs(count: matches.count)
            MatchMarkers(matches: matches)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 40)
        .padding()
    }

    func dummyPegs(count: Int) -> some View {
        return ForEach(0..<count, id: \.self) { _ in
            Circle()
        }
    }
}

#Preview {
    MatchMarkersPreview(matches: [])
    MatchMarkersPreview(matches: [.exact, .inexact, .nomatch])
    MatchMarkersPreview(matches: [.exact, .exact, .exact])
    MatchMarkersPreview(matches: [.exact, .inexact, .nomatch, .exact])
    MatchMarkersPreview(matches: [.exact, .inexact, .nomatch, .exact, .inexact])
    MatchMarkersPreview(matches: [.exact, .inexact, .nomatch, .exact, .inexact, .exact])
}
