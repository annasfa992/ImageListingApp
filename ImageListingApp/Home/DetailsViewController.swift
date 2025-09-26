//
//  DetailsViewController.swift
//  ImageListingApp
//
//  Created by Anas on 26/09/2025.
//

import UIKit
import Kingfisher
class DetailsViewController: UIViewController {
    var data : Data
    private let favoritesRepo = FavoritesRepository()
    
    
    
    
    @IBOutlet weak var cardView: UIView!
    
    @IBOutlet weak var slugLbl: UILabel!
    @IBOutlet weak var favButton: UIButton!
    @IBOutlet weak var userProfile: UIImageView!
    
    @IBOutlet weak var img: AnimatedImageView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var userLbl: UILabel!
    
    @IBOutlet weak var subTitle: UILabel!
    
    
    
    
    init(obj: Data) {
        self.data = obj
        super.init(nibName: nil, bundle: nil)
       
            self.title = "Details"
    }
    func configureGif(with gifURL: URL?) {

    if let url = gifURL {
        img.kf.setImage(with: url)
        }
        
            }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setButton()
        
       initUI()
        // Do any additional setup after loading the view.
    }
    func setButton(){
        let isFav = favoritesRepo.isFavorite(data.id ?? "")
        favButton.setImage(
            UIImage(systemName: isFav ? "heart.fill" : "heart"),
            for: .normal
        )
        favButton.tintColor = isFav  ? .systemRed : .black
    }
    func initUI(){
        img.layer.cornerRadius = 15.0
        cardView.backgroundColor = .white
        cardView.layer.cornerRadius = 12
        cardView.layer.masksToBounds = false
        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOpacity = 0.08
        cardView.layer.shadowOffset = CGSize(width: 0, height: 2)
        cardView.layer.shadowRadius = 6
        cardView.translatesAutoresizingMaskIntoConstraints = false
        self.titleLbl.text = self.data.title
        self.subTitle.text = self.data.username
        self.slugLbl.text = self.data.slug
        self.userLbl.text = self.data.user?.display_name
        
        userProfile.layer.cornerRadius = self.userProfile.frame.height / 2
        if let gifURL = URL(string: self.data.images?.original?.url ?? "") {
            configureGif(with: gifURL)
        }
        if let userImage =  URL(string: self.data.user?.avatar_url ?? ""){
            userProfile.kf.setImage(with:userImage )
        }
    }
    
    func toggleFavorite() {
        self.favoritesRepo.toggleFavorite(data)
        setButton()
    }
    @IBAction func favAction(_ sender: UIButton) {
        toggleFavorite()
    }
    

}
