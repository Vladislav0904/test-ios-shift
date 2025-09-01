//
//  ProductsCoordinator.swift
//  testios
//
//  Created by Vladislav on 25.08.2025.
//

import UIKit

class ProductsCoordinator: Coordinator {
    var navigationController: UINavigationController
    var childCoordinators: [Coordinator] = []
    weak var parentCoordinator: AppCoordinator?
    private let userService: UserService
    init(navigationController: UINavigationController, userService: UserService) {
        self.navigationController = navigationController
        self.userService = userService
    }
    func start() {
        let productsVC = ProductsViewController(userService: userService)
        productsVC.coordinator = self
        navigationController.setViewControllers([productsVC], animated: false)
    }
}
