//
//  UserViewModel.swift
//  ModernistSoftwareSwiftUICase
//
//  Created by Kaan Yeyrek on 01.07.2025.
//

import Foundation

final class UserViewModel: ObservableObject {
    @Published var users: [UserArguments] = []
    @Published var favoriteUsers: [UserArguments] = [] {
        didSet {
            saveFavorites()
        }
    }
    @Published var isLoading = false
    
    private var networkService: CoreNetworkServiceProtocol
    private var userDefaultsManager: UserDefaultsManagerProtocol
    
    init(networkService: CoreNetworkServiceProtocol =
         CoreNetworkService.shared,
         userDefaultsManager: UserDefaultsManagerProtocol =
         UserDefaultsManager()) {
        self.networkService = networkService
        self.userDefaultsManager = userDefaultsManager
        loadFavorites()
    }
    
    @MainActor
    func fetchUsers() async {
        isLoading = true
        do {
            let users: [UserArguments] =
            try await networkService.request(endpoint: .getUsers,
                                             responseType: [UserArguments].self)
            self.users = users
            self.isLoading = false
        } catch {
            self.isLoading = false
            debugPrint("Error fetching users: \(error)")
        }
    }
    func addToFavorites
    (user: UserArguments) {
        if !favoriteUsers.contains(where: { $0.id == user.id }) {
            favoriteUsers.append(user)
        }
    }
    func removeFromFavorites
    (user: UserArguments) {
        favoriteUsers.removeAll { $0.id == user.id }
    }
    private func loadFavorites() {
        if let savedFavorites: [UserArguments] =
            userDefaultsManager.get(forKey: "favoriteUsers",
                                    type: [UserArguments].self) {
            self.favoriteUsers = savedFavorites
        }
    }
    private func saveFavorites() {
          userDefaultsManager.save(favoriteUsers,
                                   forKey: "favoriteUsers")
      }
}
