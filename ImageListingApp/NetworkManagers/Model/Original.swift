
import Foundation
struct Original : Codable {
	let height : String?
	let width : String?
	let size : String?
	let url : String?
	let mp4_size : String?
	let mp4 : String?
	let webp_size : String?
	let webp : String?
	let frames : String?
	let hash : String?

	enum CodingKeys: String, CodingKey {

		case height = "height"
		case width = "width"
		case size = "size"
		case url = "url"
		case mp4_size = "mp4_size"
		case mp4 = "mp4"
		case webp_size = "webp_size"
		case webp = "webp"
		case frames = "frames"
		case hash = "hash"
	}

	// Custom initializer
	init(height: String?, width: String?, size: String?, url: String?, mp4_size: String?, mp4: String?, webp_size: String?, webp: String?, frames: String?, hash: String?) {
		self.height = height
		self.width = width
		self.size = size
		self.url = url
		self.mp4_size = mp4_size
		self.mp4 = mp4
		self.webp_size = webp_size
		self.webp = webp
		self.frames = frames
		self.hash = hash
	}

	init(from decoder: Decoder) throws {
		let values = try? decoder.container(keyedBy: CodingKeys.self)
		height = try? values?.decodeIfPresent(String.self, forKey: .height)
		width = try? values?.decodeIfPresent(String.self, forKey: .width)
		size = try? values?.decodeIfPresent(String.self, forKey: .size)
		url = try? values?.decodeIfPresent(String.self, forKey: .url)
		mp4_size = try? values?.decodeIfPresent(String.self, forKey: .mp4_size)
		mp4 = try? values?.decodeIfPresent(String.self, forKey: .mp4)
		webp_size = try? values?.decodeIfPresent(String.self, forKey: .webp_size)
		webp = try? values?.decodeIfPresent(String.self, forKey: .webp)
		frames = try? values?.decodeIfPresent(String.self, forKey: .frames)
		hash = try? values?.decodeIfPresent(String.self, forKey: .hash)
	}

}
