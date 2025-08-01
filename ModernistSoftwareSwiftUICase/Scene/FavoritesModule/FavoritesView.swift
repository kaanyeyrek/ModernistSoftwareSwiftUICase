//
//  FavoritesView.swift
//  ModernistSoftwareSwiftUICase
//
//  Created by Kaan Yeyrek on 01.07.2025.
//

import SwiftUI

struct FavoritesView: View {
    @ObservedObject var viewModel: UserViewModel
    @State private var searchQuery: String = ""
    
    var body: some View {
        NavigationView {
            VStack {
                if !viewModel.favoriteUsers.isEmpty {
                    TextField("Search favorites...",
                              text: $searchQuery)
                    .padding(.vertical, 12)
                    .padding(.horizontal)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray,
                                                                       lineWidth: 1))
                    .padding(.horizontal)
                }
                if viewModel.favoriteUsers.isEmpty {
                    Text("No favorites yet")
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    List(viewModel.favoriteUsers.filter { user in
                        searchQuery.isEmpty ||
                        user.name?.lowercased().contains(searchQuery.lowercased()) == true
                    }, id: \.id) { user in
                        VStack {
                            HStack {
                                VStack(alignment: .leading,
                                       spacing: 5) {
                                    Text(user.name ?? "No Name")
                                        .font(.headline)
                                        .lineLimit(1)
                                    Text(user.email ?? "No Email")
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                        .lineLimit(1)
                                }
                                .padding(.vertical, 10)
                                Spacer()
                                NavigationLink(destination: UserHomeDetail(user: user)) {
                                    EmptyView()
                                }
                                .opacity(0)
                                .contentShape(Rectangle())
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                                    .padding(10)
                            }
                            .padding(.horizontal)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.white)
                                    .shadow(radius: 5)
                            )
                            .padding(.bottom, 8)
                            HStack {
                                Text(viewModel.favoriteUsers.contains(where: { $0.id == user.id }) ? "Remove from Favorites" : "Add to Favorites")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                                    .padding(.leading)
                                Spacer()
                                Button(action: {
                                    if viewModel.favoriteUsers.contains(where: { $0.id == user.id }) {
                                        viewModel.removeFromFavorites(user: user)
                                    } else {
                                        viewModel.addToFavorites(user: user)
                                    }
                                }) {
                                    Image(systemName: viewModel.favoriteUsers.contains(where: { $0.id == user.id }) ?
                                          "heart.fill" : "heart")
                                        .foregroundColor(.red)
                                        .padding(8)
                                        .background(Color.white, in: Circle())
                                        .shadow(radius: 5)
                                }
                                .buttonStyle(PlainButtonStyle())
                                .padding(.trailing)
                            }
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.white)
                                    .shadow(radius: 5)
                            )
                            .padding(.bottom, 8)
                        }
                    }
                }
            }
            .navigationTitle("Favorites")
        }
    }
}
