//
//  MoodTrackerView.swift
//  Habood
//
//  Created by Stephan Karatselios on 28/8/2025.
//  Modified by Yunlong Chen on 29/8/2025
//

import SwiftUI

struct MoodTrackerView: View {
    @State private var selectedMood: String = ""
    @State private var moodHistory: [String] = []

    // List of available mood options
    let moods = ["😊 Happy", "😢 Sad", "😡 Angry", "😴 Tired", "😰 Anxious"]

    var body: some View {
        VStack(alignment: .center, spacing: 20) {
            // Original title section by Stephan
            Text("Mood Tracker")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(100)

            // Added functionality by Yunlong
            Text("How are you feeling today?")
                .font(.headline)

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

            // Show mood history
            if !moodHistory.isEmpty {
                Text("Mood History:")
                    .font(.subheadline)
                    .bold()
                List(moodHistory.reversed(), id: \.self) { mood in
                    Text(mood)
                }
                .frame(height: 200)
            }

            Spacer()
        }
        .padding()
    }
}

