//
//  UserHomeDetail.swift
//  ModernistSoftwareSwiftUICase
//
//  Created by Kaan Yeyrek on 01.07.2025.
//

import SwiftUI

struct UserHomeDetail: View {
    @StateObject var viewModel: UserDetailViewModel

    init(user: UserArguments) {
        _viewModel = StateObject(wrappedValue: UserDetailViewModel(user: user))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 10) {
                    UserDetailRow(title: "Name",
                                  value: viewModel.user.name ?? "No Name")
                    UserDetailRow(title: "Email",
                                  value: viewModel.user.email ?? "No Email")
                    UserDetailRow(title: "Phone",
                                  value: viewModel.user.phone ?? "No Phone")
                    UserDetailRow(title: "Website",
                                  value: viewModel.user.website ?? "No Website")
                }
                .padding()
                .background(Color.white)
                .cornerRadius(12)
                .shadow(radius: 5)
                .padding(.horizontal)
                if let address = viewModel.user.address {
                    VStack(alignment: .leading,
                           spacing: 10) {
                        UserDetailRow(title: "Address",
                                      value: "\(address.street ?? "No Street"), \(address.city ?? "No City")")
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
                    .shadow(radius: 5)
                    .padding(.horizontal)
                }
                if let company = viewModel.user.company {
                    VStack(alignment: .leading, spacing: 10) {
                        UserDetailRow(title: "Company",
                                      value: company.name ?? "No Company")
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
                    .shadow(radius: 5)
                    .padding(.horizontal)
                }
                Spacer()
            }
            .padding(.top)
        }
        .navigationTitle("User Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
