//
//  AuthManager.swift
//  SwiftUiPractice
//
//  Created by Zakir Khan on 02/02/2026.
//

import Foundation
//using main actor so it will run on main thread

@MainActor

final class AuthManager: ObservableObject {
    //it will tell wether user is logged in or not
    @Published var isLoggedIn: Bool = false
    
    //this will give the value of  token
    @Published var accessToken: String?
    
    func loggedIn(token: String) {
        self.isLoggedIn = true
        self.accessToken = token
        
    }
    
    func logOut() {
        self.accessToken = nil
        self.isLoggedIn = false
    }
}
