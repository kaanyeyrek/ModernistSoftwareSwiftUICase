//
//  UserListView.swift
//  ModernistSoftwareSwiftUICase
//
//  Created by Kaan Yeyrek on 01.07.2025.
//

import SwiftUI

struct UserListView: View {
    @State private var searchQuery: String = ""
    @StateObject private var viewModel: UserViewModel
    
    init(viewModel: UserViewModel = UserViewModel()) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        NavigationView {
            VStack {
                TextField("Search users...", text: $searchQuery)
                    .padding(.vertical, 12)
                    .padding(.horizontal)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray, lineWidth: 1))
                    .padding(.horizontal)
                if viewModel.isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle())
                        .padding()
                } else {
                    List(viewModel.users.filter { user in
                        searchQuery.isEmpty || user.name?.lowercased().contains(searchQuery.lowercased()) == true
                    }) { user in
                        VStack {
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(user.name ?? "No Name")
                                        .fontWeight(.bold)
                                        .font(.headline)
                                    Text(user.email ?? "No Email")
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                }
                                .padding(.vertical, 10)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                                    .padding(10)
                            }
                            .padding(.horizontal)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.white)
                                    .shadow(radius: 2)
                            )
                            .padding(.bottom, 8)
                            NavigationLink(destination: UserHomeDetail(user: user)) {
                                EmptyView()
                            }
                            .opacity(0)
                            .contentShape(Rectangle())
                            HStack {
                                Text("Like this user?")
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
                                    .shadow(radius: 2)
                            )
                            .padding(.bottom, 8)
                        }
                    }
                }
            }
            .navigationTitle("Users")
            .onAppear {
                if viewModel.users.isEmpty {
                    Task {
                        await viewModel.fetchUsers()
                    }
                }
            }
        }
    }
}
