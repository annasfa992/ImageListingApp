

import Foundation

final class UserSession {
    

    static let shared = UserSession()
    private init() {}
    

    private enum Keys {
        static let isLoggedIn = "user_is_logged_in"
        static let userEmail = "user_email"
        static let loginTimestamp = "login_timestamp"
    }
    

    var isLoggedIn: Bool {
        get {
            return UserDefaults.standard.bool(forKey: Keys.isLoggedIn)
        }
        set {
            UserDefaults.standard.set(newValue, forKey: Keys.isLoggedIn)
            UserDefaults.standard.synchronize()
            print("UserSession - Login state updated: \(newValue)")
        }
    }
    
    var userEmail: String? {
        get {
            return UserDefaults.standard.string(forKey: Keys.userEmail)
        }
        set {
            UserDefaults.standard.set(newValue, forKey: Keys.userEmail)
            UserDefaults.standard.synchronize()
        }
    }
    
    private var loginTimestamp: Date? {
        get {
            guard let timestamp = UserDefaults.standard.object(forKey: Keys.loginTimestamp) as? Date else {
                return nil
            }
            return timestamp
        }
        set {
            UserDefaults.standard.set(newValue, forKey: Keys.loginTimestamp)
            UserDefaults.standard.synchronize()
        }
    }
    

    
 
    func saveLoginState(email: String) {
        isLoggedIn = true
        userEmail = email
        loginTimestamp = Date()
        
        print("UserSession - User logged in successfully")
        print("UserSession - Email: \(email)")
        print("UserSession - Timestamp: \(Date())")
    }
    

    func clearLoginState() {

        isLoggedIn = false
        userEmail = nil
        loginTimestamp = nil
        
        // Explicitly remove from UserDefaults
        UserDefaults.standard.removeObject(forKey: Keys.isLoggedIn)
        UserDefaults.standard.removeObject(forKey: Keys.userEmail)
        UserDefaults.standard.removeObject(forKey: Keys.loginTimestamp)
        
        // Force synchronization
        UserDefaults.standard.synchronize()
        
        print("UserSession - User logged out, session and UserDefaults cleared")
    }
    

    func clearAllAppData() {

        let favoritesRepository = FavoritesRepository()
        favoritesRepository.clearAllFavorites()

        isLoggedIn = false
        userEmail = nil
        loginTimestamp = nil
        

        if let bundleID = Bundle.main.bundleIdentifier {
            UserDefaults.standard.removePersistentDomain(forName: bundleID)
            UserDefaults.standard.synchronize()
           
        }
        
       
        UserDefaults.standard.removeObject(forKey: Keys.isLoggedIn)
        UserDefaults.standard.removeObject(forKey: Keys.userEmail)
        UserDefaults.standard.removeObject(forKey: Keys.loginTimestamp)
        
      
        UserDefaults.standard.synchronize()
        
        
    }
    

    func isSessionValid() -> Bool {
       
        
        guard isLoggedIn else {
            
            return false
        }
        
        
    
        return true
    }
    

    func getSessionInfo() -> String {
        if isLoggedIn {
            let email = userEmail ?? "Unknown"
            let timestamp = loginTimestamp?.description ?? "Unknown"
            return "Logged in as: \(email), Since: \(timestamp)"
        } else {
            return "Not logged in"
        }
    }
}
