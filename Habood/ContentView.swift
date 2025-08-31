//
//  ContentView.swift
//  Habood
//
//  Created by Stephan Karatselios on 28/8/2025.
//  Modified by Yunlong Chen on 29/8/2025
//

import SwiftUI

struct ContentView: View {
    // MARK: - Navigation States
    @State var isPresentingHabit = false
    @State var isPresentingMood = false
    @State var isPresentingSettings = false
    @State var isPresentingQuote = false
    
    var body: some View {
        NavigationStack {
            // App Title
            VStack(alignment: .center) {
                Text("Habood")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(100)
            }

            // Habit Tracker Button + Navigation
            VStack(alignment: .center, spacing: 50) {
                Button("Habit Tracker") {
                    isPresentingHabit = true
                }
                .fontWeight(.heavy)
                .buttonStyle(ShadowButtonStyle())

                NavigationLink(destination: HabitTrackerView(), isActive: $isPresentingHabit) {
                    EmptyView()
                }
            }

            // Mood Tracker Button + Navigation
            VStack(alignment: .center, spacing: 50) {
                Button("Mood Tracker") {
                    isPresentingMood = true
                }
                .fontWeight(.heavy)
                .buttonStyle(ShadowButtonStyle())

                NavigationLink(destination: MoodTrackerView(), isActive: $isPresentingMood) {
                    EmptyView()
                }
            }
            // Daily Quote Button + Navigation
            VStack(alignment: .center, spacing: 50) {
                Button("Daily Quote") {
                    isPresentingQuote = true
                }
                .fontWeight(.heavy)
                .buttonStyle(ShadowButtonStyle())

                NavigationLink(destination: QuotesView(), isActive: $isPresentingQuote) {
                    EmptyView()
                }
            }
            // Settings Button + Navigation
            VStack(alignment: .center, spacing: 50) {
                Button("Settings") {
                    isPresentingSettings = true
                }
                .fontWeight(.heavy)
                .buttonStyle(ShadowButtonStyle())

                NavigationLink(destination: SettingsView(), isActive: $isPresentingSettings) {
                    EmptyView()
                }
            }

        }
    }
}

#Preview {
    ContentView()
}
