//
//  MoodHistoryView.swift
//  Habood
//
//  Created by yunlong chen on 2025/8/31.
//
import SwiftUI

struct MoodHistoryView: View {
    let history: [String]

    var body: some View {
        VStack(alignment: .leading) {
            Text("Mood History")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.bottom, 20)

            if history.isEmpty {
                Text("No mood history available.")
                    .foregroundColor(.gray)
                    .italic()
            } else {
                List(history.reversed(), id: \.self) { mood in
                    Text(mood)
                }
            }

            Spacer()
        }
        .padding()
    }
}
