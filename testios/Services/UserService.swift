//
//  UserService.swift
//  testios
//
//  Created by Vladislav on 01.09.2025.
//

final class UserService {
    private let storage: UserStorage
    init(storage: UserStorage) {
        self.storage = storage
    }
    func getCurrentUser() -> User? {
        storage.getCurrentUser()
    }
    func setOrUpdateCurrentUser(_ user: User) {
        storage.setOrUpdateCurrentUser(user)
    }
}
