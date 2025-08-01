//
//  ContentView.swift
//  ModernistSoftwareSwiftUICase
//
//  Created by Kaan Yeyrek on 01.07.2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = UserViewModel()
    
    var body: some View {
        TabView {
            UserListView(viewModel: viewModel)
                .tabItem {
                    Label("Users",
                          systemImage: "person.2.fill")
                }
            FavoritesView(viewModel: viewModel)
                .tabItem {
                    Label("Favorites",
                          systemImage: "star.fill")
                }
        }
    }
}
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
