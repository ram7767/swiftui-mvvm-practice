//
//  ContentView.swift
//  testing
//
//  Created by Ratnakaram Rama Narasimha Raju on 25/03/26.
//

import SwiftUI

struct UserView: View {
    @StateObject private var viewModel: UserViewModel
    
    
    init(viewModel: UserViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    
    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Users")
                .task {
                    await viewModel.load()
                }
        }
    }
    
    @ViewBuilder
    var content: some View {
        switch viewModel.state {
        case .idle:
            Text("No Data")
        case .loading:
            ProgressView()
        case .sucess(let users):
            List(users) { user in
                Text(user.name)
            }
        case .failure(let error):
            Text(error.localizedCapitalized)
        }
    }
    
    
}

#Preview {
    UserView(viewModel:
                UserViewModel(
                    service: UserMockServices(
                        clinet: NetworkClient(
                            baseURL: ApiConfig.live.baseURL)
                    )
                )
    )
}
