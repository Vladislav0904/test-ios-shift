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
        guard let windowScene = (scene as? UIWindowScene) else { return }
        self.window = UIWindow(windowScene: windowScene)

        let navigationController = UINavigationController()
        let userStorage = UserDefaultsUserStorage()
        let userService = UserService(storage: userStorage)
        appCoordinator = AppCoordinator(navigationController: navigationController, window: self.window!, userService: userService)
        appCoordinator?.start()
    }
}
