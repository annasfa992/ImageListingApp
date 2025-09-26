
import Foundation
class GeneralRequestModel: RequestModel {
    
     
    private var Parameters: [(String, String)] = []
    private var Header : [String:String]
    private var Body : [String:Any?]
    private var url : String
    private var page : String
    private var addAuthToken : Bool
    private var type : RequestHTTPMethod

 
    

    init(Parameters: [(String,String)] = [], Header: [String : String]? = nil, Body: [String : Any]? = nil, url: String, page: String? = nil, addAuthToken: Bool? = nil, type: RequestHTTPMethod, body: [String : Any?]? = nil) {
        self.Parameters = Parameters
        self.Header = Header ?? [:]
        self.url = url
        self.page = page ?? ""
        self.addAuthToken = addAuthToken ?? false
        self.type = type
        self.Body = body ?? [:]
  
        
    }
    
    
    override var path: String {
        return url
    }
    
    override var addAuthorizationToken: Bool {
        return addAuthToken
    }

    
    override var method: RequestHTTPMethod {
        return type
      }
    override var parameters: [(String,String)]{
       return Parameters
    }

    override var body: [String : Any?]{
        return Body
    }
    override var headers: [String : String]{
        
        return Header
    }

}
