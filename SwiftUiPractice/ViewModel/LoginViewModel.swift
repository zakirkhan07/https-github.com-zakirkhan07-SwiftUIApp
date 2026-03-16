//
//  LoginViewModel.swift
//  SwiftUiPractice
//
//  Created by Zakir Khan on 20/01/2026.
//

import Foundation


@MainActor

final class LoginViewModel: ObservableObject {
    @Published var username: String = ""
    @Published var password: String = ""
    @Published var isLoading: Bool = false
    @Published var isErrorMessage:String?
   
    func login(authManager: AuthManager) async {
        isLoading = true
        isErrorMessage = nil
        print("Username:", username)
        print("Password:", password)
        do{
            let response : LoginResponse = try await ApiService.shared.request(
                
                url: "https://dummyjson.com/auth/login",
                method: .post,
                body: [
                    "username": username,
                    "password": password,
                    "expiresInMins": 30
                ])
           
            authManager.loggedIn(token: response.accessToken)
            print(response)
            print(response.refreshToken)
        }
        catch{
            print("Zakir Error:" , error.localizedDescription)
            isErrorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
}
