//
//  HomeViewModel.swift
//  ImageListingApp
//
//  Created by Anas on 26/09/2025.
//

import Foundation

enum ViewState {
    case idle
    case loading
    case loaded
    case error(String)
    case empty
}

final class HomeViewModel {
    

    private var currentPage = 0
    private var isLoadingMore = false
    private var allGifs: [Data] = []
    private let favoritesRepository: FavoritesRepository
    

    private var isSearchActive = false
    private var currentSearchQuery: String = ""
    

    var onDataUpdated: (([Data]) -> Void)?
    var onDataAppended: (([Data]) -> Void)?
    var onStateChanged: ((ViewState) -> Void)?
    var onFavoriteCountChanged: ((Int) -> Void)?
    

    var gifs: [Data] {
        return allGifs
    }
    
    var favoriteCount: Int {
        return favoritesRepository.fetchFavorites().count
    }
    
    var isEmpty: Bool {
        return allGifs.isEmpty
    }
    

    init(favoritesRepository: FavoritesRepository = FavoritesRepository()) {
        self.favoritesRepository = favoritesRepository
    }
    

    func loadTrendingGifs() {
        // Clear search state when loading trending
        isSearchActive = false
        currentSearchQuery = ""
        currentPage = 0
        isLoadingMore = false
        onStateChanged?(.loading)
        
        let parameters = buildParameters(page: currentPage)
        
        AppServiceManager.retrieveImages(url: ConstantsURL.URLConstants.gifs, type: .get, param: parameters) { [weak self] result in
            guard let self = self else { return }
            
            DispatchQueue.main.async {
                switch result {
                case .success(let response):
                    self.handleSuccessResponse(response, isLoadMore: false)
                    
                case .failure(let error):
                    self.onStateChanged?(.error(error.message))
                }
            }
        }
    }
    
    func loadMoreGifs() {
        guard !isLoadingMore else { return }
        
        isLoadingMore = true
        currentPage += 1
        
    
        let parameters: [(String, String)]
        let url: String
        
        if isSearchActive {
            parameters = buildSearchParameters(query: currentSearchQuery, page: currentPage)
            url = ConstantsURL.URLConstants.search
        } else {
            parameters = buildParameters(page: currentPage)
            url = ConstantsURL.URLConstants.gifs
        }
        
        AppServiceManager.retrieveImages(url: url, type: .get, param: parameters) { [weak self] result in
            guard let self = self else { return }
            
            DispatchQueue.main.async {
                self.isLoadingMore = false
                
                switch result {
                case .success(let response):
                    print("Load more - isSearchActive: \(self.isSearchActive), page: \(self.currentPage), data count: \(response.data?.count ?? 0)")
                    self.handleSuccessResponse(response, isLoadMore: true)
                    
                case .failure(let error):
                    print("Load more error: \(error.message)")
                    self.currentPage -= 1
                }
            }
        }
    }
    
    func searchGifs(query: String) {
        
        isSearchActive = true
        currentSearchQuery = query
        currentPage = 0
        isLoadingMore = false
        onStateChanged?(.loading)
        
        let parameters = buildSearchParameters(query: query, page: currentPage)
        
        AppServiceManager.retrieveImages(url: ConstantsURL.URLConstants.search, type: .get, param: parameters) { [weak self] result in
            guard let self = self else { return }
            
            DispatchQueue.main.async {
                switch result {
                case .success(let response):
                    print("Search API Response - Data count: \(response.data?.count ?? 0)")
                    self.handleSuccessResponse(response, isLoadMore: false)
                    
                case .failure(let error):
                    print("Search API Error: \(error.message)")
                  
                    self.allGifs = []
                    self.onDataUpdated?(self.allGifs)
                    self.onStateChanged?(.error(error.message))
                }
            }
        }
    }
    
    func toggleFavorite(gif: Data) {
        favoritesRepository.toggleFavorite(gif)
        onFavoriteCountChanged?(favoriteCount)
    }
    
    func refreshFavoriteCount() {
        onFavoriteCountChanged?(favoriteCount)
    }
    
    func getGif(at index: Int) -> Data? {
        guard index < allGifs.count else { return nil }
        return allGifs[index]
    }
    
    func isFavorite(gif: Data) -> Bool {
        return favoritesRepository.isFavorite(gif.id ?? "")
    }
    

    private func handleSuccessResponse(_ response: images_Base, isLoadMore: Bool) {
        let newGifs = response.data ?? []
        
        print("handleSuccessResponse - newGifs count: \(newGifs.count), isLoadMore: \(isLoadMore), current allGifs count: \(allGifs.count)")
        
        if newGifs.isEmpty {
            if !isLoadMore {
           

                allGifs = []
                onDataUpdated?(allGifs)
                onStateChanged?(.empty)
            } else {
         
                onStateChanged?(.loaded)
            }
            return
        }
        
        if isLoadMore {
            print("Appending \(newGifs.count) new gifs to existing \(allGifs.count)")
            allGifs.append(contentsOf: newGifs)
            onDataAppended?(newGifs)
        } else {
            print("Replacing all data with \(newGifs.count) new gifs")
            allGifs = newGifs
            onDataUpdated?(allGifs)
        }
        
        onStateChanged?(.loaded)
    }
    
    private func buildParameters(page: Int) -> [(String, String)] {
        let fieldOrder = ["limit", "offset", "rating", "bundle"]
        let fieldValues: [String: String] = [
            "limit": "20",
            "offset": "\(page * 20)",
            "rating": "g",
            "bundle": "messaging_non_clips"
        ]
        
        var parameters: [(String, String)] = []
        for key in fieldOrder {
            if let value = fieldValues[key] {
                parameters.append((key, value))
            }
        }
        return parameters
    }
    
    private func buildSearchParameters(query: String, page: Int = 0) -> [(String, String)] {
        let fieldOrder = ["q", "limit", "offset", "rating", "lang", "bundle"]
        let fieldValues: [String: String] = [
            "q": query,
            "limit": "20",
            "offset": "\(page * 20)",
            "rating": "g",
            "lang": "en",
            "bundle": "messaging_non_clips"
        ]
        
        var parameters: [(String, String)] = []
        for key in fieldOrder {
            if let value = fieldValues[key] {
                parameters.append((key, value))
            }
        }
        return parameters
    }
}
