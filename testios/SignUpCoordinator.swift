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
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
        let vc = SignUpViewController()
        vc.coordinator = self
        navigationController.setViewControllers([vc], animated: false)
    }

    func didFinishSignUp() {
        parentCoordinator?.childDidFinish(self)
        parentCoordinator?.showProductsFlow()
    }
}
