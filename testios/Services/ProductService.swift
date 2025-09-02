//
//  ProductService.swift
//  testios
//
//  Created by Vladislav on 25.08.2025.
//

import Foundation

final class ProductService {
    private let networkClient = NetworkClient.shared

    func getProducts(completion: @escaping (Result<[ProductResponse], Error>) -> Void) {
        guard let url = URL(string: "https://fakestoreapi.com/products") else {
            completion(.failure(NSError(domain: "InvalidURL", code: -1, userInfo: nil)))
            return
        }

        networkClient.fetch(url: url) { (result: Result<[ProductResponse], Error>) in
            completion(result)
        }
    }
}
