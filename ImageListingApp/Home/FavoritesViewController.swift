//
//  FavoritesViewController.swift
//  ImageListingApp
//
//  Created by Anas on 26/09/2025.
//

import UIKit

class FavoritesViewController: UIViewController {
    

    private let viewModel: FavoritesViewModel
    

    var onSelectFavorite: ((Data) -> Void)?
    
    @IBOutlet weak var colView: UICollectionView!{
        didSet {
            self.colView.delegate = self
            self.colView.dataSource = self
            self.colView.register(imageCell.self, forCellWithReuseIdentifier: imageCell.reuseID)
        }
    }
    

    init(viewModel: FavoritesViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        self.title = "Favorites"
    }
    
    required init?(coder: NSCoder) { 
        fatalError("init(coder:) has not been implemented") 
    }
    

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bindViewModel()
        viewModel.loadFavorites()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        viewModel.refreshFavorites()
    }
    

    private func setupUI() {
        // Additional UI setup if needed
    }
    

    private func bindViewModel() {
        viewModel.onDataUpdated = { [weak self] favorites in
            DispatchQueue.main.async {
                self?.colView.reloadData()
            }
        }
        
        viewModel.onEmptyStateChanged = { [weak self] isEmpty in
            DispatchQueue.main.async {
                if isEmpty {
                    self?.showEmptyState()
                } else {
                    self?.hideEmptyState()
                }
            }
        }
        
        viewModel.onError = { [weak self] errorMessage in
            DispatchQueue.main.async {
                self?.showError(message: errorMessage)
            }
        }
    }
    

    private func showEmptyState() {

        print("No favorites available")
    }
    
    private func hideEmptyState() {

    }
    
    private func showError(message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }



}


extension FavoritesViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.favoritesCount
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: imageCell.reuseID,
            for: indexPath
        ) as! imageCell
        
        guard let favorite = viewModel.getFavorite(at: indexPath.item) else { return cell }
        

        cell.configure(isFavorite: true, favObj: favorite)
        
     
        cell.onToggleFavorite = { [weak self] in
            guard let self = self else { return }
            self.viewModel.removeFavorite(at: indexPath.item)
        }
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let favorite = viewModel.getFavorite(at: indexPath.item) else { return }
        
        // Convert FavoriteSelection to Data and navigate using coordinator
        let dataObject = favorite.toData()
        onSelectFavorite?(dataObject)
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = (collectionView.bounds.width - 12) / 2
        return CGSize(width: width, height: 220)
    }
}


extension FavoritesViewController {
    static func create() -> FavoritesViewController {
        let viewModel = FavoritesViewModel()
        return FavoritesViewController(viewModel: viewModel)
    }
}
