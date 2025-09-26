//
//  Extensions.swift
//  NewsApp
//
//  Created by Anas on 18/08/2025.
//

import Foundation
import UIKit
extension UITableViewCell {
    class func Identifier() -> String {
        return String(describing: self)
    }
    class func Xnib() -> UINib {
        return UINib(nibName: String(describing: self), bundle: nil)
    }

    
}
