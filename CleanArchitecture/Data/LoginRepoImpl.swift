//
//  LoginRepoImpl.swift
//  CleanArchitecture
//
//  Created by MacBook-27 on 14/03/26.
//

final class LoginRepoImpl: LoginRepo {
    private let api: LoginAPI
    
    init(api: LoginAPI) {
        self.api = api
    }
    
    func login(username: String, password: String) async throws -> User {
        return try await api.login(username: username, password: password)
    }
}
