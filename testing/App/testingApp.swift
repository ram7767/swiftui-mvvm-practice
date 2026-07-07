//
//  testingApp.swift
//  testing
//
//  Created by Ratnakaram Rama Narasimha Raju on 25/03/26.
//

import SwiftUI

@main
struct testingApp: App {
    private let client = NetworkClient(baseURL: ApiConfig.live.baseURL)
    
    var body: some Scene {
        WindowGroup {
            UserView(viewModel: UserViewModel(service: UserServices(clinet: client)))
        }
    }
}
