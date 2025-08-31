//
//  MoodTrackerView.swift
//  Habood
//
//  Created by Stephan Karatselios on 28/8/2025.
//  Modified by Yunlong Chen on 29/8/2025
//

import SwiftUI

// Mood Tracker screen
struct MoodTrackerView: View {
    @State private var selectedMood: String = ""
    @State private var moodHistory: [String] = []
    @State private var isShowingHistory = false

    // List of mood options
    let moods = ["😊 Happy", "😢 Sad", "😡 Angry", "😴 Tired", "😰 Anxious"]

    var body: some View {
        VStack(alignment: .center, spacing: 20) {
            // Title
            Text("Mood Tracker")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(100)

            // Prompt
            Text("How are you feeling today?")
                .font(.headline)

            // Mood buttons
            ForEach(moods, id: \.self) { mood in
                Button(action: {
                    selectedMood = mood
                    moodHistory.append(mood)
                }) {
                    Text(mood)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue.opacity(0.2))
                        .cornerRadius(10)
                }
                .padding(.horizontal, 40)
            }

            // Show selected mood
            if !selectedMood.isEmpty {
                Text("You selected: \(selectedMood)")
                    .font(.subheadline)
                    .padding()
            }

            // Button to open mood history
            Button("View Mood History") {
                isShowingHistory = true
            }
            .padding()
            .foregroundColor(.white)
            .background(Color.blue)
            .cornerRadius(8)

            // Navigation to MoodHistoryView
            NavigationLink(
                destination: MoodHistoryView(history: moodHistory),
                isActive: $isShowingHistory
            ) {
                EmptyView()
            }

            Spacer()
        }
        .padding()
    }
}
