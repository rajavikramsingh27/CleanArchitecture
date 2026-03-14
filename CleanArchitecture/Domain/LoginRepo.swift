//
//  LoginRepo.swift
//  CleanArchitecture
//
//  Created by MacBook-27 on 14/03/26.
//

protocol LoginRepo {
    func login(username: String, password: String) async throws -> User
}
