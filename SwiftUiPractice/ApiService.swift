//
//  ApiService.swift
//  SwiftUiPractice
//
//  Created by Zakir Khan on 23/01/2026.
//

import Foundation

final class ApiService {
    

    static let shared = ApiService()
    
    private init() {}
    
    func request<T: Decodable>(
        url: String,
        method: httpMethod,
        body:[String:Any]? = nil
        
    )async throws -> T{
        //checking the url if the url is correct it will outof this otheriwse throw error
        guard let url = URL(string: url) else {
            throw URLError(.badURL)
        }
        var request = URLRequest(url:url)
        request.httpMethod = method.rawValue
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        //now here we will check the body if nil it wont'get into method where it convert swiftdata into jsonobject
        if body != nil  {
            request.httpBody = try JSONSerialization.data(withJSONObject: body)
            print(body)
        }
       //here it will do network call
        let(data, response) =  try await URLSession.shared.data(for: request)
        
        //validate the response
        guard let httpResponse =  response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        guard (200...299).contains(httpResponse.statusCode) else {
            let message = String(data:data , encoding: .utf8) ?? "Unknown error"
            throw NSError(
                            domain: "API Error",
                            code: httpResponse.statusCode,
                            userInfo: [NSLocalizedDescriptionKey: message]
                        )
        }
        //decoding the data
        return try JSONDecoder().decode(T.self, from: data)
    }
    
    }

enum httpMethod: String {
    case get = "GET"
    case post = "POST"
}

