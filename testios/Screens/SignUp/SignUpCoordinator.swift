//
//  SignUpCoordinator.swift
//  testios
//
//  Created by Vladislav on 25.08.2025.
//

import UIKit

class SignUpCoordinator: Coordinator {
    var navigationController: UINavigationController
    var childCoordinators: [Coordinator] = []
    weak var parentCoordinator: AppCoordinator?
    private let userService: UserService
    init(navigationController: UINavigationController, userService: UserService) {
        self.navigationController = navigationController
        self.userService = userService
    }
    func start() {
        let signUpVC = SignUpViewController(userService: userService)
        signUpVC.coordinator = self
        navigationController.setViewControllers([signUpVC], animated: false)
    }
    func didFinishSignUp() {
        parentCoordinator?.childDidFinish(self)
        parentCoordinator?.showProductsFlow()
    }
}
