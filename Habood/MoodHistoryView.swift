//
//  MoodHistoryView.swift
//  Habood
//
//  Created by yunlong chen on 2025/8/31.
//
import SwiftUI

// View to display the list of mood history entries
struct MoodHistoryView: View {
    // Array of mood entries passed in from parent view
    let history: [String]

    var body: some View {
        VStack(alignment: .leading) {
            // Title
            Text("Mood History")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.bottom, 20)

            // Display message if history is empty
            if history.isEmpty {
                Text("No mood history available.")
                    .foregroundColor(.gray)
                    .italic()
            } else {
                // Display mood history in reversed order (most recent first)
                List(history.reversed(), id: \.self) { mood in
                    Text(mood)
                }
            }

            Spacer()
        }
        .padding()
    }
}
