//
//  LoginViewController.swift
//  ImageListingApp
//
//  Created by Anas on 26/09/2025.
//

import UIKit
import Foundation

final class LoginViewController: UIViewController, UITextFieldDelegate {
    private let viewModel: LoginViewModel
    private let headerView = UIView()
    private let welcomeLabel = UILabel()
    
    private let emailField = UITextField()
    private let passwordField = UITextField()
    private let loginButton = UIButton(type: .system)
    private let containerView = UIView()
    
    
    
    init(viewModel: LoginViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.white
        
        setupHeader()
        setupContainer()
        setupFields()
        setupButton()
        viewModel.onLoginFailure = { [weak self] message in
    self?.showAlert(message: message)
        }
    }
    
    private func setupHeader() {
        headerView.backgroundColor = "043CA1".color
        headerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(headerView)
        
        welcomeLabel.text = "Hey!\nWelcome Back"
        welcomeLabel.numberOfLines = 2
        welcomeLabel.font = UIFont.boldSystemFont(ofSize: 28)
        welcomeLabel.textColor = .white
        welcomeLabel.translatesAutoresizingMaskIntoConstraints = false
        headerView.addSubview(welcomeLabel)
        
        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            headerView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.3),
            
            welcomeLabel.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 24),
            welcomeLabel.bottomAnchor.constraint(equalTo: headerView.bottomAnchor, constant: -24)
        ])
    }
    
    private func setupContainer() {
        containerView.backgroundColor = .white
        containerView.layer.cornerRadius = 24
        containerView.layer.masksToBounds = false
        
        // Shadow settings
        containerView.layer.shadowColor = UIColor.black.cgColor
        containerView.layer.shadowOpacity = 0.1
        containerView.layer.shadowOffset = CGSize(width: 0, height: 4)
        containerView.layer.shadowRadius = 12
        
        containerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(containerView)
        
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: -20),
            containerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            containerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            containerView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
        ])
    }
    
    private func setupFields() {
        emailField.placeholder = "Email"
        emailField.autocapitalizationType = .none
        emailField.backgroundColor = UIColor(white: 0.95, alpha: 1)
        emailField.layer.cornerRadius = 12
        emailField.setLeftPadding(12)
        emailField.translatesAutoresizingMaskIntoConstraints = false
        emailField.delegate = self
        emailField.layer.borderWidth = 1
        emailField.layer.borderColor = "043CA1".color.cgColor
        
        passwordField.placeholder = "Password"
        passwordField.isSecureTextEntry = true
        passwordField.backgroundColor = UIColor(white: 0.95, alpha: 1)
        passwordField.layer.cornerRadius = 12
        passwordField.setLeftPadding(12)
        passwordField.translatesAutoresizingMaskIntoConstraints = false
        passwordField.delegate = self
        passwordField.layer.borderWidth = 1
        passwordField.layer.borderColor = "043CA1".color.cgColor
        
        let stack = UIStackView(arrangedSubviews: [emailField, passwordField])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(stack)
        
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 40),
            stack.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -24),
            emailField.heightAnchor.constraint(equalToConstant: 50),
            passwordField.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    private func setupButton() {
        loginButton.setTitle("Login", for: .normal)
        loginButton.backgroundColor = "043CA1".color
        loginButton.setTitleColor(.white, for: .normal)
        loginButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        loginButton.layer.cornerRadius = 12
        loginButton.translatesAutoresizingMaskIntoConstraints = false
        loginButton.addTarget(self, action: #selector(didTapLogin), for: .touchUpInside)
        containerView.addSubview(loginButton)
        
        NSLayoutConstraint.activate([
            loginButton.topAnchor.constraint(equalTo: passwordField.bottomAnchor, constant: 32),
            loginButton.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 40),
            loginButton.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -40),
            loginButton.heightAnchor.constraint(equalToConstant: 55)
        ])
    }
    @objc private func didTapLogin() {
        viewModel.login(email: emailField.text ?? "",
                                password: passwordField.text ?? "")
      }
  
    
    private func showAlert(message: String) {
        let alert = UIAlertController(
            title: "Login Failed",
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
}
