//
//  FavoritesRepository.swift
//  ImageListingApp
//
//  Created by Anas on 26/09/2025.
//

import Foundation
import RealmSwift


final class FavoritesRepository {
    
    private let realm = try! Realm()
    
    /// Save or update a FavoriteSelection
    func saveFavorite(_ favorite: Data) {
      
            // Convert to Realm Object
            let fav = FavoriteSelection.fromResponse(favorite)

            // Save into Realm
            try! realm.write {
                realm.add(fav, update: .modified)
            }
        
    }
    
    /// Delete a favorite by ID
    func deleteFavorite(by id: String) {
        if let fav = realm.object(ofType: FavoriteSelection.self, forPrimaryKey: id) {
            try! realm.write {
                realm.delete(fav)
            }
        }
    }
    
    /// Fetch all favorites
    func fetchFavorites() -> [FavoriteSelection] {
        return Array(realm.objects(FavoriteSelection.self))
    }
    
    /// Check if item is already a favorite
    func isFavorite(_ id: String) -> Bool {
        return realm.object(ofType: FavoriteSelection.self, forPrimaryKey: id) != nil
    }
    
    /// Toggle favorite: add if missing, remove if exists
    func toggleFavorite(_ favorite: Data) {
        if isFavorite(favorite.id ?? "") {
            deleteFavorite(by: favorite.id ?? "")
        } else {
            saveFavorite(favorite)
        }
    }
    
    /// Clear all favorites from Realm database
    func clearAllFavorites() {
        try! realm.write {
            let allFavorites = realm.objects(FavoriteSelection.self)
            realm.delete(allFavorites)
        }
        print("FavoritesRepository - All favorites cleared from Realm database")
    }
}
