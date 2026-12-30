//
//  ContentView.swift
//  TripMate
//
//  Created by Maksim Sazanovich
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            TabView {
                Tab("Home", systemImage: "house") {
                    Text("Home")
                }
                
                Tab("MyTrips", systemImage: "briefcase") {
                    Text("MyTrips")
                }
                
                Tab("Explore", systemImage: "safari") {
                    Text("Explore")
                }
                
                Tab("Saved", systemImage: "bookmark") {
                    Text("Saved")
                }
                
                Tab("Profile", systemImage: "person") {
                    Text("Profile")
                }
            }
        }
    }
}

#Preview {
    ContentView()
        .environment(\.locale, .init(identifier: "ru"))
}
