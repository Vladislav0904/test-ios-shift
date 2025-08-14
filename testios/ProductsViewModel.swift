//
//  ProductsViewModel.swift
//  testios
//
//  Created by Vladislav on 09.08.2025.
//

import Foundation

final class ProductsViewModel {
    
    private(set) var products: [ProductResponse] = []
    
    func getProducts(completion: @escaping () -> Void) {
        Task { [weak self] in
            
            do {
                let url = URL(string: "https://fakestoreapi.com/products")!
                let (data, _) = try await URLSession.shared.data(from: url)
                let jsonDecoder = JSONDecoder()
                self?.products = try jsonDecoder.decode([ProductResponse].self, from: data)
                completion()
            } catch {
                print(error)
                completion()
            }
        }
    }
}
