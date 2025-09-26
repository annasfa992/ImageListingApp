

import Foundation
struct User : Codable {
	let avatar_url : String?
	let banner_image : String?
	let banner_url : String?
	let profile_url : String?
	let username : String?
	let display_name : String?
	let description : String?
	let instagram_url : String?
	let website_url : String?
	let is_verified : Bool?

	enum CodingKeys: String, CodingKey {

		case avatar_url = "avatar_url"
		case banner_image = "banner_image"
		case banner_url = "banner_url"
		case profile_url = "profile_url"
		case username = "username"
		case display_name = "display_name"
		case description = "description"
		case instagram_url = "instagram_url"
		case website_url = "website_url"
		case is_verified = "is_verified"
	}

	// Custom initializer
	init(avatar_url: String?, banner_image: String?, banner_url: String?, profile_url: String?, username: String?, display_name: String?, description: String?, instagram_url: String?, website_url: String?, is_verified: Bool?) {
		self.avatar_url = avatar_url
		self.banner_image = banner_image
		self.banner_url = banner_url
		self.profile_url = profile_url
		self.username = username
		self.display_name = display_name
		self.description = description
		self.instagram_url = instagram_url
		self.website_url = website_url
		self.is_verified = is_verified
	}

	init(from decoder: Decoder) throws {
		let values = try? decoder.container(keyedBy: CodingKeys.self)
		avatar_url = try? values?.decodeIfPresent(String.self, forKey: .avatar_url)
      banner_image = try? values?.decodeIfPresent(String.self, forKey: .banner_image)
		banner_url = try? values?.decodeIfPresent(String.self, forKey: .banner_url)
       profile_url = try? values?.decodeIfPresent(String.self, forKey: .profile_url)
		  username = try? values?.decodeIfPresent(String.self, forKey: .username)
      display_name = try? values?.decodeIfPresent(String.self, forKey: .display_name)
       description = try? values?.decodeIfPresent(String.self, forKey: .description)
     instagram_url = try? values?.decodeIfPresent(String.self, forKey: .instagram_url)
       website_url = try? values?.decodeIfPresent(String.self, forKey: .website_url)
       is_verified = try? values?.decodeIfPresent(Bool.self, forKey: .is_verified)
	}

}
