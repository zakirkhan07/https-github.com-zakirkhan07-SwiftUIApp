//
//  LoginResponse.swift
//  SwiftUiPractice
//
//  Created by Zakir Khan on 31/01/2026.
//

struct LoginResponse: Decodable {
    let id: Int
    let username: String
    let email: String
    let firstName: String
    let lastName: String
    let gender: String
    let image: String
    let accessToken: String
    let refreshToken: String
}


