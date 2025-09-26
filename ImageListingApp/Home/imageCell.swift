//
//  imageCell.swift
//  ImageListingApp
//
//  Created by Anas on 26/09/2025.
//

import Foundation
import UIKit
import Kingfisher
final class imageCell: UICollectionViewCell {
    
    static let reuseID = "imageCell"
    
    private let cardView = UIView()
    private let imageView = AnimatedImageView()
    private let brandLabel = UILabel()
    private let nameLabel = UILabel()
    private let favButton = UIButton(type: .system)
    
    var onToggleFavorite: (() -> Void)?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    private func setupUI() {

        cardView.backgroundColor = .white
        cardView.layer.cornerRadius = 12
        cardView.layer.masksToBounds = false
        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOpacity = 0.08
        cardView.layer.shadowOffset = CGSize(width: 0, height: 2)
        cardView.layer.shadowRadius = 6
        cardView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(cardView)
        

        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.layer.cornerRadius = 12

        brandLabel.font = .boldSystemFont(ofSize: 14)
        brandLabel.textColor = .black
        

        nameLabel.font = .systemFont(ofSize: 12)
        nameLabel.textColor = .darkGray
        nameLabel.numberOfLines = 0
        

        favButton.setImage(UIImage(systemName: "heart"), for: .normal)
        favButton.tintColor = .black
        favButton.addTarget(self, action: #selector(toggleFav), for: .touchUpInside)
        favButton.translatesAutoresizingMaskIntoConstraints = false
        

        let labelsStack = UIStackView(arrangedSubviews: [brandLabel, nameLabel])
        labelsStack.axis = .vertical
        labelsStack.spacing = 2
        labelsStack.translatesAutoresizingMaskIntoConstraints = false
        
        cardView.addSubview(imageView)
        cardView.addSubview(favButton)
        cardView.addSubview(labelsStack)
        

        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 4),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 4),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -4),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -4),
            
            imageView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 8),
            imageView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 8),
            imageView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -8),
            imageView.heightAnchor.constraint(equalToConstant: 120),
            
            favButton.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 8),
            favButton.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -8),
            favButton.widthAnchor.constraint(equalToConstant: 24),
            favButton.heightAnchor.constraint(equalToConstant: 24),
            
            labelsStack.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 8),
            labelsStack.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 8),
            labelsStack.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -8),
            labelsStack.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -8)
        ])
    }
    
    @objc private func toggleFav() {
        onToggleFavorite?()
    }
    func configureGif(with gifURL: URL?) {

                if let url = gifURL {
                    imageView.kf.setImage(with: url)
                }
        
            }
  
    func configure(with obj : Data? = nil, isFavorite: Bool? = nil,favObj:FavoriteSelection?=nil) {
        
        if favObj != nil {
            favButton.isHidden =  true
            brandLabel.text = favObj?.username == "" ? "-" : favObj?.username
            nameLabel.text = favObj?.title

            if let gifURL = URL(string: favObj?.images?.original?.url ?? "") {
                configureGif(with: gifURL)
            }
        }
        else {
            brandLabel.text = obj?.username == "" ? "-" : obj?.username
            nameLabel.text = obj?.title
            favButton.setImage(
                UIImage(systemName: isFavorite ?? false ? "heart.fill" : "heart"),
                for: .normal
            )
            favButton.tintColor = isFavorite ?? false ? .systemRed : .black
            if let gifURL = URL(string: obj?.images?.original?.url ?? "") {
                configureGif(with: gifURL)
            }
        }
    }
}
