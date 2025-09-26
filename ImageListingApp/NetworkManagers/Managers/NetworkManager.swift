
import Foundation


import Foundation
import UIKit

class ServiceManager  {
    public weak var task: URLSessionTask?
    // MARK: - Properties
    public static let shared: ServiceManager = ServiceManager()
    public var baseURL: String = ConstantsURL.URLConstants.baseUrl


}

// MARK: - Public Functions
extension ServiceManager {
 
    func  sendRequest<T: Codable>(request: RequestModel, completion: @escaping(Swift.Result<T, ErrorModel>?,Bool?,Int? ) -> Void) {
        if request.isLoggingEnabled.0 {
            LogManager.req(request)
        }
        
        let urlRequest = request.urlRequest()
        //
    
        print(urlRequest.curlString)
        /// Uncomment for rest service

            task = URLSession.shared.dataTask(with: urlRequest) { data, response, error in
                guard let data = data, let responseModel = try? JSONDecoder().decode(T.self, from: data) else {
             
                    return
                }
                let statusCode = ((response as? HTTPURLResponse) != nil) ? (response as! HTTPURLResponse).statusCode :500
                switch statusCode {
                    
                case 200...309:
             
                  
                    completion(Result.success(responseModel), true, statusCode)
                    
                case 401:
                   break
                    
                case 404:
                    break
                case 500:
                    DispatchQueue.main.async {
                        completion(Result.failure(ErrorModel(.cannotConnectToHost, "")), true, statusCode)
                      
                    }
                  
                    
                default:
                    self.task?.cancel()
                }
            }
            
            task?.resume()
        }
    
}
class ErrorModel: Error {
    
    // MARK: - Properties
    var errorKey: ErrorKey
    var message: String
    
    init(_ ErrorKey: ErrorKey , _ Message : String ) {
        self.errorKey = ErrorKey
        self.message = Message
    }
}

// MARK: - Public Functions
extension ErrorModel {
    
    
    
    
    class func errorMessage(ErrorCode : ErrorKey , ErrorMessage : String) -> ErrorModel{
        
        return ErrorModel(ErrorCode,ErrorMessage)
    }
}
enum ErrorKey:Error {
    case invalidURL
    case unauthorized
    case failedTokenRefresh
    case forbidden
    case notFound
    case underlying(Error)
    case decodingError(String)
    case keyNotFound(String, String)
    case typeMismatch(String)
    case valueNotFound(String)
    case dataCorrupted(String)
    case noInternetConnection(String)
    case requestTimedOut
    case cannotConnectToHost
    case networkError(String)
    
    var localizedDescription: String {
        switch self {
        case .invalidURL:
            return "invalidURL"
        case .unauthorized:
            return "unauthorized"
        case .failedTokenRefresh:
            return "failedTokenRefresh"
        case .forbidden:
            return "forbidden"
        case .notFound:
            return "notFound"
        case .underlying(let error):
            return error.localizedDescription
        case .decodingError(let decodingError):
            return decodingError
        case .keyNotFound(let key, let context):
            return "\(key), \(context)"
        case .typeMismatch(let typeMismatch):
            return typeMismatch
        case .valueNotFound(let valueNotFound):
            return valueNotFound
        case .noInternetConnection(let errorMessage):
            return errorMessage
        case .requestTimedOut:
            return "Endpoint request timed out."
        case .cannotConnectToHost:
            return "cannotConnectToHost"
        case .networkError(let networkError):
            return networkError
        case .dataCorrupted(let dataCorrupted):
            return dataCorrupted
        }
    }
}
