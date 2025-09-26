//
//  DetailsViewModel.swift
//  ImageListingApp
//
//  Created by Anas on 26/09/2025.
//

import Foundation

final class DetailsViewModel {
    

    private let gifData: Data
    private let favoritesRepository: FavoritesRepository
    

    var onFavoriteStateChanged: ((Bool) -> Void)?
    var onDataUpdated: ((GifDetailModel) -> Void)?
    

    var isFavorite: Bool {
        return favoritesRepository.isFavorite(gifData.id ?? "")
    }
    
    var detailModel: GifDetailModel {
        return GifDetailModel(
            title: gifData.title ?? "No Title",
            username: gifData.username ?? "Unknown",
            slug: gifData.slug ?? "",
            displayName: gifData.user?.display_name ?? "Unknown User",
            gifURL: gifData.images?.original?.url ?? "",
            userAvatarURL: gifData.user?.avatar_url ?? ""
        )
    }
    

    init(gifData: Data, favoritesRepository: FavoritesRepository = FavoritesRepository()) {
        self.gifData = gifData
        self.favoritesRepository = favoritesRepository
    }
    
   
    func loadDetails() {
        onDataUpdated?(detailModel)
        onFavoriteStateChanged?(isFavorite)
    }
    
    func toggleFavorite() {
        favoritesRepository.toggleFavorite(gifData)
        onFavoriteStateChanged?(isFavorite)
    }
}


struct GifDetailModel {
    let title: String
    let username: String
    let slug: String
    let displayName: String
    let gifURL: String
    let userAvatarURL: String
}
