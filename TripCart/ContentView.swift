//
//  ContentView.swift
//  TripCart
//
//  Created by Anto iOS MacBook Pro


import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView{
            Home()
                .tabItem {
                    Image(systemName: "house")
                }
            Text("Explore")
                .tabItem {
                    Image(systemName: "safari")
                }
            Text("Heart")
                .tabItem {
                    Image(systemName: "heart")
                }
            Text("Person")
                .tabItem {
                    Image(systemName: "person")
                }
            
        }
        .accentColor(.black)
    }
}

#Preview {
    ContentView()
}
