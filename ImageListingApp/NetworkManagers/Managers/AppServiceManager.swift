//
//  AppServiceManager.swift
//  NewsApp
//
//  Created by Anas on 18/08/2025.
//

import Foundation
class AppServiceManager {
    
    class func retrieveImages(url:String,type:RequestHTTPMethod, param:[(String,String)] = [],completion: @escaping(Swift.Result<images_Base, ErrorModel>) -> Void) {
        ServiceManager.shared.sendRequest(request: GeneralRequestModel(Parameters:param,url: url, type: type)) { (result,_,_) in
            completion(result!)
        }
    }
}
