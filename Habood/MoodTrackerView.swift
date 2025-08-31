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
    @State private var isShowingHistory = false

    let moods = ["😊 Happy", "😢 Sad", "😡 Angry", "😴 Tired", "😰 Anxious"]

    var body: some View {
        VStack(alignment: .center, spacing: 20) {
            Text("Mood Tracker")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(100)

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

            if !selectedMood.isEmpty {
                Text("You selected: \(selectedMood)")
                    .font(.subheadline)
                    .padding()
            }

            
            Button("View Mood History") {
                isShowingHistory = true
            }
            .padding()
            .foregroundColor(.white)
            .background(Color.blue)
            .cornerRadius(8)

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
