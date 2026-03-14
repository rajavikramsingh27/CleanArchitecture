//
//  LoginCordinator.swift
//  CleanArchitecture
//
//  Created by MacBook-27 on 14/03/26.
//

import UIKit
import SwiftUI

struct LoginCoordinator {
    static func loginView() -> LoginView {
        let api = LoginAPIImpl()
        let repository = LoginRepoImpl(api: api)
        let loginUseCase = LoginUseCaseImpl(repository: repository)
        let viewModel = LoginViewModel(loginUseCase: loginUseCase)
        let view = LoginView(viewModel: viewModel)
        
        return view
    }
}
