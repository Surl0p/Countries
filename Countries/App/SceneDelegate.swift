//
//  SceneDelegate.swift
//  Countries
//
//  Created by Ivan Pavlov on 06.03.2026.
//

import UIKit
import SwiftUI

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    // MARK: Window
    var window: UIWindow?

    // MARK: Navigation Style
    private func applyNavigationStyle(to navigationController: UINavigationController) {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(
            red: 242.0 / 255.0,
            green: 242.0 / 255.0,
            blue: 247.0 / 255.0,
            alpha: 1.0
        )
        appearance.shadowColor = nil

        navigationController.navigationBar.standardAppearance = appearance
        navigationController.navigationBar.scrollEdgeAppearance = appearance
        navigationController.navigationBar.compactAppearance = appearance
    }

    // MARK: UIScene Lifecycle
    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = (scene as? UIWindowScene) else { return }

        let tabBarController = UITabBarController()

        let uiKitVC = UIKitCountriesViewController()
        let uiKitNav = UINavigationController(rootViewController: uiKitVC)
        uiKitNav.navigationBar.prefersLargeTitles = false
        applyNavigationStyle(to: uiKitNav)
        uiKitNav.tabBarItem = UITabBarItem(title: "UI kit", image: UIImage(systemName: "square.grid.3x3.fill"), selectedImage: nil)

        let swiftUIVC = UIHostingController(rootView: SwiftUICountriesView())
        let swiftUINav = UINavigationController(rootViewController: swiftUIVC)
        swiftUINav.navigationBar.prefersLargeTitles = false
        applyNavigationStyle(to: swiftUINav)
        swiftUINav.tabBarItem = UITabBarItem(title: "Swift UI", image: UIImage(systemName: "swift"), selectedImage: nil)

        tabBarController.viewControllers = [uiKitNav, swiftUINav]

        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = tabBarController
        window.makeKeyAndVisible()
        self.window = window
    }

    func sceneDidDisconnect(_ scene: UIScene) {
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
    }

    func sceneWillResignActive(_ scene: UIScene) {
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
    }
}
