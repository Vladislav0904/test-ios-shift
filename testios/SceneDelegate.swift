//
//  SceneDelegate.swift
//  testios
//
//  Created by Vladislav on 05.08.2025.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    var appCoordinator: AppCoordinator?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard
            let windowScene = (scene as? UIWindowScene)
        else {
            return
        }
        let window = UIWindow(windowScene: windowScene)
        self.window = window

        let navigationController = UINavigationController()
        let userStorage = UserDefaultsUserStorage()
        let userService = UserService(storage: userStorage)
        appCoordinator = AppCoordinator(navigationController: navigationController, window: window, userService: userService)
        appCoordinator?.start()
    }
}
