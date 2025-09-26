
import Foundation
struct Images : Codable {
	let original : Original?
	let fixed_height : Fixed_height?
	let fixed_height_downsampled : Fixed_height_downsampled?
	let fixed_height_small : Fixed_height_small?
	let fixed_width : Fixed_width?
	let fixed_width_downsampled : Fixed_width_downsampled?
	let fixed_width_small : Fixed_width_small?

	enum CodingKeys: String, CodingKey {

		case original = "original"
		case fixed_height = "fixed_height"
		case fixed_height_downsampled = "fixed_height_downsampled"
		case fixed_height_small = "fixed_height_small"
		case fixed_width = "fixed_width"
		case fixed_width_downsampled = "fixed_width_downsampled"
		case fixed_width_small = "fixed_width_small"
	}

	// Custom initializer
	init(original: Original?, fixed_height: Fixed_height? = nil, fixed_height_downsampled: Fixed_height_downsampled? = nil, fixed_height_small: Fixed_height_small? = nil, fixed_width: Fixed_width? = nil, fixed_width_downsampled: Fixed_width_downsampled? = nil, fixed_width_small: Fixed_width_small? = nil) {
		self.original = original
		self.fixed_height = fixed_height
		self.fixed_height_downsampled = fixed_height_downsampled
		self.fixed_height_small = fixed_height_small
		self.fixed_width = fixed_width
		self.fixed_width_downsampled = fixed_width_downsampled
		self.fixed_width_small = fixed_width_small
	}

	init(from decoder: Decoder) throws {
		let values = try? decoder.container(keyedBy: CodingKeys.self)
		original = try? values?.decodeIfPresent(Original.self, forKey: .original)
		fixed_height = try? values?.decodeIfPresent(Fixed_height.self, forKey: .fixed_height)
		fixed_height_downsampled = try? values?.decodeIfPresent(Fixed_height_downsampled.self, forKey: .fixed_height_downsampled)
		fixed_height_small = try? values?.decodeIfPresent(Fixed_height_small.self, forKey: .fixed_height_small)
		fixed_width = try? values?.decodeIfPresent(Fixed_width.self, forKey: .fixed_width)
		fixed_width_downsampled = try? values?.decodeIfPresent(Fixed_width_downsampled.self, forKey: .fixed_width_downsampled)
		fixed_width_small = try? values?.decodeIfPresent(Fixed_width_small.self, forKey: .fixed_width_small)
	}

}
