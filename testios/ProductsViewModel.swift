//
//  ProductsViewModel.swift
//  testios
//
//  Created by Vladislav on 09.08.2025.
//

import Foundation
final class ProductsViewModel {
    private let productService = ProductService()
    private(set) var products: [ProductResponse] = []
    func getProducts(completion: @escaping () -> Void) {
        productService.getProducts { [weak self] result in
            switch result {
            case .success(let products):
                DispatchQueue.main.async {
                    self?.products = products
                    completion()
                }
            case .failure(let error):
                print("Error fetching products: \(error)")
                DispatchQueue.main.async {
                    // Обработка ошибки, например, показать алерт
                    completion()
                }
            }
        }
    }
}
