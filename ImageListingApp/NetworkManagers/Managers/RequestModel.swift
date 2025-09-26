

import Foundation

import UIKit

enum RequestHTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = " DELETE"
    
    
    func getRequest() -> String {
         return self.rawValue
     }
    
}

enum SampleViewModelChange {
    case didValueChanged
    case didError
}

class RequestModel: NSObject {
    private func percentEscapeString(_ string: String) -> String {
       var characterSet = CharacterSet.alphanumerics
       characterSet.insert(charactersIn: "-._* ")
       
       return string
         .addingPercentEncoding(withAllowedCharacters: characterSet)!
         .replacingOccurrences(of: " ", with: "+")
         .replacingOccurrences(of: " ", with: "+", options: [], range: nil)
     }
     

    var path: String {
        return ""
    }
    var parameters: [(String, String)] {
        return []
    }
    var headers: [String: String] {
        return [:]
    }
    var method: RequestHTTPMethod {
        
        return method
    }
    
    var postBody: String {
        return ""
    }

    var body: [String: Any?] {
        return [:]
    }
    
    // (request, response)
    var isLoggingEnabled: (Bool, Bool) {
        return (true, true)
    }
    var hideLoader: Bool {
        return true
    }
    var showError: Bool {
        return true
    }
    var handleErrorCode: Bool {
        return false
    }
    var addAuthorizationToken: Bool {
        return false
    }


}


extension RequestModel {
    
    func urlRequest() -> URLRequest {
        
        var endpoint: String = ServiceManager.shared.baseURL.appending(path)
        var url = URLComponents(string: endpoint)!
        var queryItems = [URLQueryItem]()
        


        let queryString = parameters
            .map { "\($0.0)=\($0.1.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")" }
            .joined(separator: "&")

        let fullURLString = "\(endpoint)?api_key=\(ConstantsURL.URLConstants.API_KEY)&\(queryString)"
        
        let newUrl = URL(string: fullURLString)!
        
        
        var request: URLRequest = URLRequest(url:newUrl)
        
        request.httpMethod = method.rawValue

        for header in headers {
            request.addValue(header.value, forHTTPHeaderField: header.key)
        }
        
        
        
        if method != RequestHTTPMethod.get{
            do {
                
                let jsonData = try? JSONSerialization.data(withJSONObject: body)
                request.httpBody = jsonData
                
            } catch let error {
                LogManager.e("Request body parse error: \(error.localizedDescription)")
            }
        }
            return request
        
    }
}

extension URLRequest {

    /**
     Returns a cURL command representation of this URL request.
     */
    public var curlString: String {
        
        guard let url = url else { return "" }
        var baseCommand = #"curl "\#(url.absoluteString)""#

        if httpMethod == "HEAD" {
            baseCommand += " --head"
        }

        var command = [baseCommand]

        if let method = httpMethod, method != "GET" && method != "HEAD" {
            command.append("-X \(method)")
        }

        if let headers = allHTTPHeaderFields {
            for (key, value) in headers where key != "Cookie" {
                command.append("-H '\(key): \(value)'")
            }
        }

        if let data = httpBody, let body = String(data: data, encoding: .utf8) {
            command.append("-d '\(body)'")
        }

        return command.joined(separator: " \\\n\t")
    }

}

