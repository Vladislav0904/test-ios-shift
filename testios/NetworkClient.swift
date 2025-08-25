//
//  NetworkClient.swift
//  testios
//
//  Created by Vladislav on 25.08.2025.
//

import Foundation

final class NetworkClient {
    static let shared = NetworkClient()
    private let session: URLSession

    private init() {
        self.session = URLSession(configuration: .default)
    }

    func fetch<T: Decodable>(url: URL, completion: @escaping (Result<T, Error>) -> Void) {
        let task = session.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else {
                completion(.failure(NSError(domain: "DataError", code: -1, userInfo: nil)))
                return
            }
            do {
                let decodedData = try JSONDecoder().decode(T.self, from: data)
                completion(.success(decodedData))
            } catch {
                completion(.failure(error))
            }
        }
        task.resume()
    }
}
