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

    init(navigationController: UINavigationController, window: UIWindow) {
        self.navigationController = navigationController
        self.window = window
    }

    func start() {
        window.rootViewController = navigationController
        window.makeKeyAndVisible()

        if UserDefaults.standard.string(forKey: "firstName") != nil {
            showProductsFlow()
        } else {
            showSignUpFlow()
        }
    }

    func showSignUpFlow() {
        let signUpCoordinator = SignUpCoordinator(navigationController: navigationController)
        signUpCoordinator.parentCoordinator = self
        childCoordinators.append(signUpCoordinator)
        signUpCoordinator.start()
    }

    func showProductsFlow() {
        let productsCoordinator = ProductsCoordinator(navigationController: navigationController)
        productsCoordinator.parentCoordinator = self
        childCoordinators.append(productsCoordinator)
        productsCoordinator.start()
    }

    func childDidFinish(_ child: Coordinator?) {
        for (index, coordinator) in childCoordinators.enumerated() {
            if coordinator === child {
                childCoordinators.remove(at: index)
                break
            }
        }
    }
}
