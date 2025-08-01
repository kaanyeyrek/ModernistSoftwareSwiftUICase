//
//  UserHomeDetailViewModel.swift
//  ModernistSoftwareSwiftUICase
//
//  Created by Kaan Yeyrek on 01.07.2025.
//

import Foundation

final class UserDetailViewModel: ObservableObject {
    @Published var user: UserArguments

    init(user: UserArguments) {
        self.user = user
    }
}
