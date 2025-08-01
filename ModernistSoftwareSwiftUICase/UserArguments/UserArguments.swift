//
//  UserArguments.swift
//  SevenAppsCase
//
//  Created by Kaan Yeyrek on 17.01.2025.
//

import Foundation

public struct UserArguments: Codable,
                             Identifiable {
    public var id: Int
    public var name: String?
    public var email: String?
    public var phone: String?
    public var website: String?
    public var address: Address?
    public var company: Company?
    
    public init(id: Int,
                name: String? = nil,
                email: String? = nil,
                phone: String? = nil,
                website: String? = nil,
                address: Address? = nil,
                company: Company? = nil) {
        self.id = id
        self.name = name
        self.email = email
        self.phone = phone
        self.website = website
        self.address = address
        self.company = company
    }
}
public struct Address: Codable {
    let street: String?
    let suite: String?
    let city: String?
    let zipcode: String?
    let geo: Geo?
}
public struct Geo: Codable {
    let lat: String?
    let lng: String?
}
public struct Company: Codable {
    let name: String?
    let catchPhrase: String?
    let bs: String?
}
