//
//  CleanArchitectureApp.swift
//  CleanArchitecture
//
//  Created by MacBook-27 on 14/03/26.
//

import SwiftUI

@main
struct CleanArchitectureApp: App {
    var body: some Scene {
        WindowGroup {
            LoginCoordinator.loginView()
        }
    }
}
