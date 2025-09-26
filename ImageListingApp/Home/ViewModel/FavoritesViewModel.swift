//
//  FavoritesViewModel.swift
//  ImageListingApp
//
//  Created by Anas on 26/09/2025.
//

import Foundation

final class FavoritesViewModel {
    

    private let favoritesRepository: FavoritesRepository
    private var favorites: [FavoriteSelection] = []
    

    var onDataUpdated: (([FavoriteSelection]) -> Void)?
    var onEmptyStateChanged: ((Bool) -> Void)?
    var onError: ((String) -> Void)?
    

    var favoritesCount: Int {
        return favorites.count
    }
    
    var isEmpty: Bool {
        return favorites.isEmpty
    }
    

    init(favoritesRepository: FavoritesRepository = FavoritesRepository()) {
        self.favoritesRepository = favoritesRepository
    }
    

    func loadFavorites() {
        do {
            favorites = favoritesRepository.fetchFavorites()
            onDataUpdated?(favorites)
            onEmptyStateChanged?(isEmpty)
        } catch {
            onError?("Failed to load favorites: \(error.localizedDescription)")
        }
    }
    
    func removeFavorite(at index: Int) {
        guard index < favorites.count else {
            onError?("Invalid index")
            return
        }
        
        let favoriteToRemove = favorites[index]
        favoritesRepository.deleteFavorite(by: favoriteToRemove.id)
        favorites.remove(at: index)
        
        onDataUpdated?(favorites)
        onEmptyStateChanged?(isEmpty)
    }
    
    func getFavorite(at index: Int) -> FavoriteSelection? {
        guard index < favorites.count else { return nil }
        return favorites[index]
    }
    
    func refreshFavorites() {
        loadFavorites()
    }
}


extension FavoritesViewModel {
    
    
    func getFavoriteDisplayModel(at index: Int) -> FavoriteDisplayModel? {
        guard let favorite = getFavorite(at: index) else { return nil }
        
        return FavoriteDisplayModel(
            id: favorite.id,
            title: favorite.title ?? "No Title",
            username: favorite.username ?? "Unknown",
            gifURL: favorite.images?.original?.url ?? ""
        )
    }
}


struct FavoriteDisplayModel {
    let id: String
    let title: String
    let username: String
    let gifURL: String
}
