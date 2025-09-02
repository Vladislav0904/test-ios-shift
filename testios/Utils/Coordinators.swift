//
//  Coordinators.swift
//  testios
//
//  Created by Vladislav on 22.08.2025.
//

import Foundation
import  UIKit

protocol Coordinator: AnyObject {
    var navigationController: UINavigationController { get set }
    var childCoordinators: [Coordinator] { get set }
    func start()
}

protocol SignUpScreen: AnyObject {
    var coordinator: SignUpCoordinator? { get set }
}

protocol ProductsScreen: AnyObject {
    var coordinator: ProductsCoordinator? { get set }
}
