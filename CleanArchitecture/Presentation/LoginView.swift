
//
//  LoginView.swift
//  CleanArchitecture
//
//  Created by MacBook-27 on 14/03/26.
//

import SwiftUI

struct LoginView: View {
    @ObservedObject var viewModel: LoginViewModel
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

//#Preview {
//    ContentView(viewModel: <#LoginViewModel#>)
//}
