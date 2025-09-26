//
//  FavoriteSelction.swift
//  ImageListingApp
//
//  Created by Anas on 26/09/2025.
//

import Foundation
import RealmSwift

class FavoriteSelection: Object {
    @Persisted(primaryKey: true) var id: String
    @Persisted var type : String?

    @Persisted var url : String?
    @Persisted var slug : String?
    @Persisted var bitly_gif_url : String?
    @Persisted var bitly_url : String?
    @Persisted var embed_url : String?
    @Persisted var username : String?
    @Persisted var source : String?
    @Persisted var title : String?
    @Persisted var rating : String?
    @Persisted var content_url : String?
    @Persisted var source_tld : String?
    @Persisted var source_post_url : String?
    @Persisted var source_caption : String?
    @Persisted var is_sticker : Int?
    @Persisted var import_datetime : String?
    @Persisted var trending_datetime : String?
    @Persisted var images : FavoriteImages?
    @Persisted var user : FavoriteUser?
    @Persisted var analytics_response_payload : String?
    @Persisted var alt_text : String?
    @Persisted var is_low_contrast : Bool?
    
}
class FavoriteUser :  Object {
    @Persisted var avatar_url : String?
    @Persisted var banner_image : String?
    @Persisted var banner_url : String?
    @Persisted var profile_url : String?
    @Persisted var username : String?
    @Persisted var display_name : String?
    @Persisted var instagram_url : String?
    @Persisted var website_url : String?
    @Persisted var is_verified : Bool?
}
class FavoriteImages : Object {
    @Persisted var original : FavoriteOriginal?
    
}
class FavoriteOriginal : Object {
    @Persisted var height : String?
    @Persisted var width : String?
    @Persisted var size : String?
    @Persisted var url : String?
    @Persisted var mp4_size : String?
    @Persisted var mp4 : String?
    @Persisted var webp_size : String?
    @Persisted var webp : String?
    @Persisted var frames : String?
  
    
}


extension FavoriteSelection {
    
    /// Create a Realm object from API response
    static func fromResponse(_ response: Data) -> FavoriteSelection {
        let obj = FavoriteSelection()
        obj.id = response.id ?? ""
        obj.type = response.type
        obj.url = response.url
        obj.slug = response.slug
        obj.bitly_gif_url = response.bitly_gif_url
        obj.bitly_url = response.bitly_url
        obj.embed_url = response.embed_url
        obj.username = response.username
        obj.source = response.source
        obj.title = response.title
        obj.rating = response.rating
        obj.content_url = response.content_url
        obj.source_tld = response.source_tld
        obj.source_post_url = response.source_post_url
        obj.source_caption = response.source_caption
        obj.is_sticker = response.is_sticker
        obj.import_datetime = response.import_datetime
        obj.trending_datetime = response.trending_datetime
        obj.analytics_response_payload = response.analytics_response_payload
        obj.alt_text = response.alt_text
        obj.is_low_contrast = response.is_low_contrast
        
        // Map nested user
        if let apiUser = response.user {
            let user = FavoriteUser()
            user.avatar_url = apiUser.avatar_url
            user.banner_image = apiUser.banner_image
            user.banner_url = apiUser.banner_url
            user.profile_url = apiUser.profile_url
            user.username = apiUser.username
            user.display_name = apiUser.display_name
            user.instagram_url = apiUser.instagram_url
            user.website_url = apiUser.website_url
            user.is_verified = apiUser.is_verified
            obj.user = user
        }
        
        // Map nested images
        if let apiImages = response.images {
            let images = FavoriteImages()
            if let apiOriginal = apiImages.original {
                let original = FavoriteOriginal()
                original.height = apiOriginal.height
                original.width = apiOriginal.width
                original.size = apiOriginal.size
                original.url = apiOriginal.url
                original.mp4_size = apiOriginal.mp4_size
                original.mp4 = apiOriginal.mp4
                original.webp_size = apiOriginal.webp_size
                original.webp = apiOriginal.webp
                original.frames = apiOriginal.frames
                images.original = original
            }
            obj.images = images
        }
        
        return obj
    }
    
    /// Convert Realm object back to API Data model
    func toData() -> Data {
        // Convert nested user object
        var apiUser: User? = nil
        if let realmUser = self.user {
            apiUser = User(
                avatar_url: realmUser.avatar_url,
                banner_image: realmUser.banner_image,
                banner_url: realmUser.banner_url,
                profile_url: realmUser.profile_url,
                username: realmUser.username,
                display_name: realmUser.display_name,
                description: nil, // Not stored in FavoriteUser
                instagram_url: realmUser.instagram_url,
                website_url: realmUser.website_url,
                is_verified: realmUser.is_verified
            )
        }
        
        // Convert nested images object
        var apiImages: Images? = nil
        if let realmImages = self.images {
            var apiOriginal: Original? = nil
            if let realmOriginal = realmImages.original {
                apiOriginal = Original(
                    height: realmOriginal.height,
                    width: realmOriginal.width,
                    size: realmOriginal.size,
                    url: realmOriginal.url,
                    mp4_size: realmOriginal.mp4_size,
                    mp4: realmOriginal.mp4,
                    webp_size: realmOriginal.webp_size,
                    webp: realmOriginal.webp,
                    frames: realmOriginal.frames,
                    hash: nil // Not stored in FavoriteOriginal
                )
            }
            apiImages = Images(original: apiOriginal)
        }
        
        // Create and return Data object with all properties mapped
        return Data(
            type: self.type,
            id: self.id,
            url: self.url,
            slug: self.slug,
            bitly_gif_url: self.bitly_gif_url,
            bitly_url: self.bitly_url,
            embed_url: self.embed_url,
            username: self.username,
            source: self.source,
            title: self.title,
            rating: self.rating,
            content_url: self.content_url,
            source_tld: self.source_tld,
            source_post_url: self.source_post_url,
            source_caption: self.source_caption,
            is_sticker: self.is_sticker,
            import_datetime: self.import_datetime,
            trending_datetime: self.trending_datetime,
            images: apiImages,
            user: apiUser,
            analytics_response_payload: self.analytics_response_payload,
            analytics: nil, // Not stored in FavoriteSelection
            alt_text: self.alt_text,
            is_low_contrast: self.is_low_contrast
        )
    }
}
