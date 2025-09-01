//
//  ProductsViewModel.swift
//  testios
//
//  Created by Vladislav on 09.08.2025.
//

import Foundation
final class ProductsViewModel {
    private let productService = ProductService()
    private let userService: UserService

    init(userService: UserService) {
            self.userService = userService
        }

    private(set) var products: [ProductResponse] = []
    func getProducts(completion: @escaping () -> Void) {
        productService.getProducts { [weak self] result in
            switch result {
            case .success(let products):
                self?.products = products
            case .failure(let error):
                print("Error fetching products: \(error)")
            }
            completion()
        }
    }

    func getFirstName() -> String {
        if let user = userService.getCurrentUser() {
            return user.firstName
        } else {
            return "N/A"
        }
    }
}
