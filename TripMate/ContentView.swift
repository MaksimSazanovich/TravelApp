//
//  ContentView.swift
//  TripMate
//
//  Created by Maksim Sazanovich
//

import SwiftUI

import Home
import MyTrips
import Explore
import Saved
import Profile

struct ContentView: View {
    var body: some View {
        VStack {
            TabView {
                Tab("Home", systemImage: "house") {
                    HomeView()
                }
                
                Tab("MyTrips", systemImage: "briefcase") {
                    MyTripsView()
                }
                
                Tab("Explore", systemImage: "safari") {
                    ExploreView()
                }
                
                Tab("Saved", systemImage: "bookmark") {
                    SavedView()
                }
                
                Tab("Profile", systemImage: "person") {
                    ProfileView()
                }
            }
            // TODO: green tint color
        }
    }
}

#Preview {
    ContentView()
        .environment(\.locale, .init(identifier: "ru"))
}
