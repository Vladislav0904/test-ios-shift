//
//  UserStorage.swift
//  testios
//
//  Created by Vladislav on 01.09.2025.
//

protocol UserStorage {
    func getCurrentUser() -> User?
    func setOrUpdateCurrentUser(_ user: User)
}
