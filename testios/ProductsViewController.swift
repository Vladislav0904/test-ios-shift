//
//  ProductsViewController.swift
//  testios
//
//  Created by Vladislav on 09.08.2025.
//

import UIKit

final class ProductsViewController: UIViewController {
    
    private let viewModel = ProductsViewModel()
    
    private lazy var productsView: ProductsView = {
        let view = ProductsView { [weak self] in
            self?.sayHello()
        }
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
    }
    
    private func fetchProducts() {
        viewModel.getProducts { [weak self] in
                DispatchQueue.main.async {
                    self?.productsView.productsTableView.reloadData()
                }
        }
    }
}

extension ProductsViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.products.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let product = viewModel.products[indexPath.row]
        cell.textLabel?.text = "\(product.title) — $\(product.price)"
        cell.textLabel?.numberOfLines = 0
        return cell
    }
}

private extension ProductsViewController {
    
    func setup() {
        view.backgroundColor = .systemBackground
        view.addSubview(productsView)
        NSLayoutConstraint.activate([
            productsView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 8),
            productsView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -8),
            productsView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            productsView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -8),
        ])
        productsView.productsTableView.dataSource = self
        fetchProducts()
    }
    
    func sayHello(){
        let firstName = UserDefaults.standard.string(forKey: "firstName")!
        showAlert(title: String(localized: "Greetings"), message: String(localized: "Hello Message") + firstName)
    }
    
    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: String(localized: "OK"), style: .default))
        self.present(alert, animated: true)
    }
    
}
