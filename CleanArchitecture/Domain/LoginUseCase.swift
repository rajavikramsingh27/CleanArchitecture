//
//  UseCases.swift
//  CleanArchitecture
//
//  Created by MacBook-27 on 14/03/26.
//

enum LoginError: Error {
    case emptyUsername
    case emptyPassword
    case invalidCredentials
    case networkError
    case unknown
}

protocol LoginUseCase {
    func execute(username: String, password: String) async throws -> User
}

final class LoginUseCaseImpl: LoginUseCase {
    private let repository: LoginRepo
    
    init(repository: LoginRepo) {
        self.repository = repository
    }
    
    func execute(username: String, password: String) async throws -> User {
        guard !username.isEmpty else { throw LoginError.emptyUsername }
        guard !password.isEmpty else { throw LoginError.emptyPassword }
        
        do {
            return try await repository.login(username: username, password: password)
        } catch let error as LoginError {
            throw error
        } catch {
            throw LoginError.unknown
        }
    }
}
