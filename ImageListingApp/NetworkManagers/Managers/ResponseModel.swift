
import Foundation
struct ResponseModel<T: Codable>: Codable {

    let data : T?
    let status : String?
  
    
    
    var request: RequestModel?
    
    
    public init(from decoder: Decoder) throws {
        let keyedContainer = try decoder.container(keyedBy: CodingKeys.self)
        
        let values = try decoder.container(keyedBy: CodingKeys.self)
      
        data = try? keyedContainer.decode(T.self, forKey: CodingKeys.data)
        status = try values.decodeIfPresent(String.self, forKey: .status)
       
        
      
    }
}


extension ResponseModel {
    
    private enum CodingKeys: String, CodingKey {
        
        case status = "status"
        case data = "result"
      
        
    }
}

