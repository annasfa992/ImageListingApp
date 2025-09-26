//
//  LoginViewModel.swift
//  ImageListingApp
//
//  Created by Anas on 26/09/2025.
//

import Foundation
// Login
final class LoginViewModel {

    var onLoginSuccess: (() -> Void)?
    var onLoginFailure: ((String) -> Void)?
  
    func login(email: String, password: String) {

            guard !email.isEmpty, !password.isEmpty else {
                onLoginFailure?("Email and password cannot be empty.")
                return
            }
            
            guard email.contains("@"), email.contains(".") else {
                onLoginFailure?("Please enter a valid email.")
                return
            }
            
            guard password.count >= 4 else {
                onLoginFailure?("Password must be at least 6 characters.")
                return
            }
            

            UserSession.shared.saveLoginState(email: email)
            
     
            onLoginSuccess?()
        }
}
