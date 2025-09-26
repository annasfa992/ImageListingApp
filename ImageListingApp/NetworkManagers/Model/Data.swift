
import Foundation
struct Data : Codable {
	let type : String?
	let id : String?
	let url : String?
	let slug : String?
	let bitly_gif_url : String?
	let bitly_url : String?
	let embed_url : String?
	let username : String?
	let source : String?
	let title : String?
	let rating : String?
	let content_url : String?
	let source_tld : String?
	let source_post_url : String?
	let source_caption : String?
	let is_sticker : Int?
	let import_datetime : String?
	let trending_datetime : String?
	let images : Images?
	let user : User?
	let analytics_response_payload : String?
	let analytics : Analytics?
	let alt_text : String?
	let is_low_contrast : Bool?

	enum CodingKeys: String, CodingKey {

		case type = "type"
		case id = "id"
		case url = "url"
		case slug = "slug"
		case bitly_gif_url = "bitly_gif_url"
		case bitly_url = "bitly_url"
		case embed_url = "embed_url"
		case username = "username"
		case source = "source"
		case title = "title"
		case rating = "rating"
		case content_url = "content_url"
		case source_tld = "source_tld"
		case source_post_url = "source_post_url"
		case source_caption = "source_caption"
		case is_sticker = "is_sticker"
		case import_datetime = "import_datetime"
		case trending_datetime = "trending_datetime"
		case images = "images"
		case user = "user"
		case analytics_response_payload = "analytics_response_payload"
		case analytics = "analytics"
		case alt_text = "alt_text"
		case is_low_contrast = "is_low_contrast"
	}

	// Custom initializer for creating Data manually
	init(type: String?, id: String?, url: String?, slug: String?, bitly_gif_url: String?, bitly_url: String?, embed_url: String?, username: String?, source: String?, title: String?, rating: String?, content_url: String?, source_tld: String?, source_post_url: String?, source_caption: String?, is_sticker: Int?, import_datetime: String?, trending_datetime: String?, images: Images?, user: User?, analytics_response_payload: String?, analytics: Analytics?, alt_text: String?, is_low_contrast: Bool?) {
		self.type = type
		self.id = id
		self.url = url
		self.slug = slug
		self.bitly_gif_url = bitly_gif_url
		self.bitly_url = bitly_url
		self.embed_url = embed_url
		self.username = username
		self.source = source
		self.title = title
		self.rating = rating
		self.content_url = content_url
		self.source_tld = source_tld
		self.source_post_url = source_post_url
		self.source_caption = source_caption
		self.is_sticker = is_sticker
		self.import_datetime = import_datetime
		self.trending_datetime = trending_datetime
		self.images = images
		self.user = user
		self.analytics_response_payload = analytics_response_payload
		self.analytics = analytics
		self.alt_text = alt_text
		self.is_low_contrast = is_low_contrast
	}

	init(from decoder: Decoder) throws {
		let values = try? decoder.container(keyedBy: CodingKeys.self)
		type = try? values?.decodeIfPresent(String.self, forKey: .type)
		id = try? values?.decodeIfPresent(String.self, forKey: .id)
		url = try? values?.decodeIfPresent(String.self, forKey: .url)
		slug = try? values?.decodeIfPresent(String.self, forKey: .slug)
		bitly_gif_url = try? values?.decodeIfPresent(String.self, forKey: .bitly_gif_url)
		bitly_url = try? values?.decodeIfPresent(String.self, forKey: .bitly_url)
		embed_url = try? values?.decodeIfPresent(String.self, forKey: .embed_url)
		username = try? values?.decodeIfPresent(String.self, forKey: .username)
		source = try? values?.decodeIfPresent(String.self, forKey: .source)
		title = try? values?.decodeIfPresent(String.self, forKey: .title)
		rating = try? values?.decodeIfPresent(String.self, forKey: .rating)
		content_url = try? values?.decodeIfPresent(String.self, forKey: .content_url)
		source_tld = try? values?.decodeIfPresent(String.self, forKey: .source_tld)
		source_post_url = try? values?.decodeIfPresent(String.self, forKey: .source_post_url)
		source_caption = try? values?.decodeIfPresent(String.self, forKey: .source_caption)
		is_sticker = try? values?.decodeIfPresent(Int.self, forKey: .is_sticker)
		import_datetime = try? values?.decodeIfPresent(String.self, forKey: .import_datetime)
		trending_datetime = try? values?.decodeIfPresent(String.self, forKey: .trending_datetime)
		images = try? values?.decodeIfPresent(Images.self, forKey: .images)
		user = try? values?.decodeIfPresent(User.self, forKey: .user)
		analytics_response_payload = try? values?.decodeIfPresent(String.self, forKey: .analytics_response_payload)
		analytics = try? values?.decodeIfPresent(Analytics.self, forKey: .analytics)
		alt_text = try? values?.decodeIfPresent(String.self, forKey: .alt_text)
		is_low_contrast = try? values?.decodeIfPresent(Bool.self, forKey: .is_low_contrast)
	}

}
