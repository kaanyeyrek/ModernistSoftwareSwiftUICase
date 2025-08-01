//
//  UserDefaultsManager.swift
//  ModernistSoftwareSwiftUICase
//
//  Created by Kaan Yeyrek on 01.07.2025.
//

import Foundation

protocol UserDefaultsManagerProtocol {
    func save
    <T: Codable>
    (_ object: T,
     forKey key: String)
    func get
    <T: Codable>
    (forKey key: String,
     type: T.Type)
    -> T?
    func remove
    (forKey key: String)
}

final class UserDefaultsManager: UserDefaultsManagerProtocol {
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    
    func save
    <T: Codable>
    (_ object: T,
     forKey key: String) {
        do {
            let encodedData = try encoder.encode(object)
            UserDefaults.standard.set(encodedData,
                                      forKey: key)
        } catch {
            debugPrint("Error encoding object for key \(key): \(error)")
        }
    }
    func get
    <T: Codable>
    (forKey key: String,
     type: T.Type)
    -> T? {
        if let data = UserDefaults.standard.data(forKey: key) {
            do {
                let decodedObject = try decoder.decode(T.self,
                                                       from: data)
                return decodedObject
            } catch {
                debugPrint("Error decoding object for key \(key): \(error)")
            }
        }
        return nil
    }
    func remove(forKey key: String) {
        UserDefaults.standard.removeObject(forKey: key)
    }
}
