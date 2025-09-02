//
//  UserDefaultsUserStorage.swift
//  testios
//
//  Created by Vladislav on 01.09.2025.
//

import Foundation

final class UserDefaultsUserStorage: UserStorage {
    private let firstNameKey = "firstName"
    func getCurrentUser() -> User? {
        guard let firstName = UserDefaults.standard.string(forKey: firstNameKey) else {
            return nil
        }
        return User(firstName: firstName)
    }
    func setOrUpdateCurrentUser(_ user: User) {
        UserDefaults.standard.set(user.firstName, forKey: firstNameKey)
    }
}
