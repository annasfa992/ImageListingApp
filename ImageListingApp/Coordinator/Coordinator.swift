//
//  Coordinator.swift
//  ImageListingApp
//
//  Created by Anas on 26/09/2025.
//

import Foundation
import UIKit

protocol Coordinator: AnyObject {
    var navigationController: UINavigationController { get }
    func start()
}
