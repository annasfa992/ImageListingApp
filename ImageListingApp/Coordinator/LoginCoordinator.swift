//
//  LoginCoordinator.swift
//  ImageListingApp
//
//  Created by Anas on 26/09/2025.
//

import Foundation
import UIKit
final class LoginCoordinator: Coordinator {
    let navigationController: UINavigationController
    var onLoginSuccess: (() -> Void)?
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        let vm = LoginViewModel()
        let vc = LoginViewController(viewModel: vm)
        vm.onLoginSuccess = { [weak self] in
            self?.onLoginSuccess?()
               }
        navigationController.setViewControllers([vc], animated: true)
    }
    private func showHome() {
        let homeVC = HomeViewController(viewModel: HomeViewModel())
            navigationController.setViewControllers([homeVC], animated: true)
        }
}
