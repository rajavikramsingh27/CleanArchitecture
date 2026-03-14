//
//  LoginAPI.swift
//  CleanArchitecture
//
//  Created by MacBook-27 on 14/03/26.
//

import Foundation

protocol LoginAPI {
    func login(username: String, password: String) async throws -> User
}

final class LoginAPIImpl: LoginAPI {
    func login(username: String, password: String) async throws -> User {
        let url = URL(string: "https://api.example.com/login")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = try JSONEncoder().encode(["username": username, "password": password])
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw LoginError.invalidCredentials
        }
        
        return try JSONDecoder().decode(User.self, from: data)
    }
}
