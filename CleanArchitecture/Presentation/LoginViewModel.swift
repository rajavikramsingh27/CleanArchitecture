//
//  ViewModel.swift
//  CleanArchitecture
//
//  Created by MacBook-27 on 14/03/26.
//

import Combine

class LoginViewModel: ObservableObject {
    @Published var username = ""
    @Published var password = ""
    @Published var errorMessage: String?
    @Published var isLoading = false
    
    private let loginUseCase: LoginUseCase
    
    init(loginUseCase: LoginUseCase) {
        self.loginUseCase = loginUseCase
    }
    
    func loginTapped() {
        Task {
            isLoading = true
            defer { isLoading = false }
            
            do {
                let user = try await loginUseCase.execute(username: username, password: password)
                errorMessage = nil
                print("Logged in successfully: \(user.name)")
            } catch let error as LoginError {
                switch error {
                case .emptyUsername:
                    errorMessage = "Username cannot be empty."
                case .emptyPassword:
                    errorMessage = "Password cannot be empty."
                case .invalidCredentials:
                    errorMessage = "Invalid username or password."
                case .networkError:
                    errorMessage = "Network error. Please try again."
                case .unknown:
                    errorMessage = "Unexpected error occurred."
                }
            } catch {
                errorMessage = "Unexpected error occurred."
            }
        }
    }
}
