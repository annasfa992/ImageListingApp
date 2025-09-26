//
//  AppCoordinator.swift
//  ImageListingApp
//
//  Created by Anas on 26/09/2025.
//

import Foundation
import UIKit
final class AppCoordinator: Coordinator {
    let navigationController: UINavigationController
    private lazy var loginCoordinator = LoginCoordinator(
           navigationController: navigationController
       )
       private lazy var homeCoordinator = HomeCoordinator(
           navigationController: navigationController
       )
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {

        // Check if user is already logged in
        if UserSession.shared.isSessionValid() {
           
            showHome()
        } else {
           
            showLogin()
        }
    }

    private func showLogin() {
      
           UserSession.shared.clearLoginState()
           
           loginCoordinator.onLoginSuccess = { [weak self]  in
              
               self?.showHome()
           }
           loginCoordinator.start()
       }
       
       private func showHome() {
           homeCoordinator.onLogout = { [weak self] in
     
               UserSession.shared.clearAllAppData()
  
            
               self?.start()
           }

                  homeCoordinator.onShowDetails = { [weak self] obj in
                      self?.showDetails(for: obj)
                  }
                  homeCoordinator.onShowFavorites = { [weak self] in
                      self?.showFavorites()
                  }
           homeCoordinator.start()
       }
    private func showDetails(for obj: Data) {
        let detailsVC = DetailsViewController(obj: obj)
        navigationController.pushViewController(detailsVC, animated: true)
    }
    
    private func showFavorites() {
        let favoritesVC = FavoritesViewController.create()
        
        // Set up navigation callback for when user selects a favorite
        favoritesVC.onSelectFavorite = { [weak self] favoriteData in
            self?.showDetails(for: favoriteData)
        }
        
        navigationController.pushViewController(favoritesVC, animated: true)
    }
}

