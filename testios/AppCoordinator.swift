//
//  AppCoordinator.swift
//  testios
//
//  Created by Vladislav on 25.08.2025.
//

import UIKit

class AppCoordinator: Coordinator {
    var navigationController: UINavigationController
    var childCoordinators: [Coordinator] = []
    var window: UIWindow
    private let userService: UserService

    init(navigationController: UINavigationController, window: UIWindow, userService: UserService) {
        self.navigationController = navigationController
        self.window = window
        self.userService = userService
    }

    func start() {
        window.rootViewController = navigationController
        window.makeKeyAndVisible()

        if userService.getCurrentUser() != nil {
            showProductsFlow()
        } else {
            showSignUpFlow()
        }
    }

    func showSignUpFlow() {
        let signUpCoordinator = SignUpCoordinator(navigationController: navigationController, userService: userService)
        signUpCoordinator.parentCoordinator = self
        childCoordinators.append(signUpCoordinator)
        signUpCoordinator.start()
    }

    func showProductsFlow() {
        let productsCoordinator = ProductsCoordinator(navigationController: navigationController, userService: userService)
        productsCoordinator.parentCoordinator = self
        childCoordinators.append(productsCoordinator)
        productsCoordinator.start()
    }

    func childDidFinish(_ child: Coordinator?) {
        for (index, coordinator) in childCoordinators.enumerated() where coordinator === child {
            childCoordinators.remove(at: index)
        }
    }
}
