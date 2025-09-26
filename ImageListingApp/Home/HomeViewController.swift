//
//  HomeViewController.swift
//  ImageListingApp
//
//  Created by Anas on 26/09/2025.
//

import UIKit

class HomeViewController: UIViewController, UITextFieldDelegate {
    

    @IBOutlet weak var badgeView: UIView!
    @IBOutlet weak var badge: UILabel!
    @IBOutlet weak var searchBar: UISearchBar!
    @IBOutlet weak var colView: UICollectionView!{
        didSet {
            self.colView.delegate = self
            self.colView.dataSource = self
            self.colView.register(imageCell.self, forCellWithReuseIdentifier: imageCell.reuseID)
        }
    }
    

    private let viewModel: HomeViewModel
    

    var onSelectImage: ((Data) -> Void)?
    var onShowFavorites: (() -> Void)?
    var onLogout: (() -> Void)?
     

    init(viewModel: HomeViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        self.title = "Home"
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bindViewModel()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        

        clearSearchBarAndResetState()
        viewModel.refreshFavoriteCount()
        viewModel.loadTrendingGifs()
    }
    

    private func clearSearchBarAndResetState() {

        searchBar.text = nil
        

        searchBar.showsCancelButton = false
        

        searchBar.resignFirstResponder()
        
        print("HomeViewController - Search bar cleared and reset to non-search state")
    }
    

    private func setupUI() {
        setupSearchBar()
        setupNavigationBar()
    }
    
    private func setupSearchBar() {
        searchBar.delegate = self
        if let textField = searchBar.value(forKey: "searchField") as? UITextField {
            textField.delegate = self
        }
        searchBar.placeholder = "Search"
        searchBar.barTintColor = UIColor.clear
        searchBar.backgroundColor = UIColor.clear
        searchBar.isTranslucent = true
        searchBar.setBackgroundImage(UIImage(), for: .any, barMetrics: .default)
    }
    
    private func setupNavigationBar() {

        let logoutButton = UIBarButtonItem(
            title: "Logout",
            style: .plain,
            target: self,
            action: #selector(logoutButtonTapped)
        )
        logoutButton.tintColor = .systemRed
        navigationItem.rightBarButtonItem = logoutButton
        

        if let userEmail = UserSession.shared.userEmail {
            navigationItem.title = "Welcome"
            print("HomeViewController - Logged in as: \(userEmail)")
        }
    }
    

    private func bindViewModel() {

        viewModel.onDataUpdated = { [weak self] gifs in
            DispatchQueue.main.async {
                print("ViewController - Data updated with \(gifs.count) gifs")
                UIView.performWithoutAnimation {
                    self?.colView.reloadData()
                }
                
            
                DispatchQueue.main.async {
                    self?.scrollToTop(animated: false)
                }
            }
        }
        

        viewModel.onDataAppended = { [weak self] newGifs in
            DispatchQueue.main.async {
                guard let self = self else { return }
                let startIndex = self.viewModel.gifs.count - newGifs.count
                let indexPaths = (startIndex..<self.viewModel.gifs.count).map {
                    IndexPath(item: $0, section: 0)
                }
                UIView.performWithoutAnimation {
                    self.colView.insertItems(at: indexPaths)
                }
            }
        }
        

        viewModel.onStateChanged = { [weak self] state in
            DispatchQueue.main.async {
                print("ViewController - State changed to: \(state)")
                self?.handleViewState(state)
            }
        }
        

        viewModel.onFavoriteCountChanged = { [weak self] count in
            DispatchQueue.main.async {
                self?.updateBadge(count: count)
            }
        }
    }

    private func handleViewState(_ state: ViewState) {
        switch state {
        case .idle:
            hideEmptyStateMessage()
            break
            
        case .loading:
            hideEmptyStateMessage()
           
            break
            
        case .loaded:
            hideEmptyStateMessage()
    
            break
            
        case .error(let message):
            hideEmptyStateMessage()
            showError(message: message)
            
        case .empty:

            showEmptyState()
        }
    }
    
    private func showError(message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    private func showEmptyState() {

        let searchText = searchBar.text ?? ""
        let message = searchText.isEmpty ? "No GIFs available" : "No results found for '\(searchText)'"
        

        print("Empty state: \(message)")
        

        showTemporaryMessage(message)
    }
    
    private func hideEmptyStateMessage() {
  
    }
    
    private func showTemporaryMessage(_ message: String) {

        let alert = UIAlertController(title: "No Results", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    

    private func updateBadge(count: Int) {
        badgeView.layer.cornerRadius = badgeView.frame.height / 2.0
        badgeView.isHidden = count == 0
        badge.text = count == 0 ? "" : "\(count)"
        badgeView.backgroundColor = count == 0 ? .clear : .red
    }
    

    private func scrollToTop(animated: Bool = true) {
        guard viewModel.gifs.count > 0 else { 
            print("HomeViewController - No data available to scroll to top")
            return 
        }
        
        let indexPath = IndexPath(item: 0, section: 0)
        colView.scrollToItem(at: indexPath, at: .top, animated: animated)
        print("HomeViewController - Scrolled to top of collection view")
    }
    

    @IBAction func showFav(_ sender: UIButton) {
        onShowFavorites?()
    }
    
    @objc private func logoutButtonTapped() {
        onLogout?()
    }
}




extension HomeViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.gifs.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: imageCell.reuseID,
            for: indexPath
        ) as! imageCell
        
        guard let gif = viewModel.getGif(at: indexPath.item) else { return cell }
        
        let isFav = viewModel.isFavorite(gif: gif)
        cell.configure(with: gif, isFavorite: isFav)
        

        cell.onToggleFavorite = { [weak self] in
            guard let self = self else { return }
            self.viewModel.toggleFavorite(gif: gif)
            collectionView.reloadItems(at: [indexPath])
        }
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let gif = viewModel.getGif(at: indexPath.item) else { return }
        onSelectImage?(gif)
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = (collectionView.bounds.width - 12) / 2
        return CGSize(width: width, height: 220)
    }
    
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        let lastItem = viewModel.gifs.count - 5
        if indexPath.item == lastItem {
            viewModel.loadMoreGifs()
        }
    }
}



extension HomeViewController: UISearchBarDelegate {
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        guard let query = searchBar.text, !query.isEmpty else { return }
        viewModel.searchGifs(query: query)
        view.endEditing(true)
    }
    
    func textFieldShouldClear(_ textField: UITextField) -> Bool {

        viewModel.loadTrendingGifs()
        return true
    }
    
    func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
        searchBar.showsCancelButton = true
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.showsCancelButton = false
        searchBar.text = nil
        searchBar.resignFirstResponder()
        

        viewModel.loadTrendingGifs()
    }
}


extension HomeViewController {
    static func create() -> HomeViewController {
        let viewModel = HomeViewModel()
        return HomeViewController(viewModel: viewModel)
    }
}
