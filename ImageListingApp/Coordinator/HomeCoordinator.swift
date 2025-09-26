//
//  HomeCoordinator.swift
//  ImageListingApp
//
//  Created by Anas on 26/09/2025.
//

import Foundation
import UIKit
final class HomeCoordinator: Coordinator {
    let navigationController: UINavigationController
    var onLogout: (() -> Void)?
    var onShowDetails: ((Data) -> Void)?
    var onShowFavorites: (() -> Void)?
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        let vm = HomeViewModel()
        let vc = HomeViewController(viewModel: vm)

        vc.onSelectImage = { [weak self] obj in
            self?.onShowDetails?(obj)
        }
                
        vc.onShowFavorites = { [weak self] in
            self?.onShowFavorites?()
        }
        
        vc.onLogout = { [weak self] in
            self?.onLogout?()
        }
        
        
        navigationController.setViewControllers([vc], animated: true)
    }
}
