//
//  UserViewModel.swift
//  testing
//
//  Created by Ratnakaram Rama Narasimha Raju on 21/06/26.
//
import SwiftUI
import Combine

@MainActor
final class UserViewModel: ObservableObject {
    @Published private(set) var state: States<[User]> = .idle
    
    private let service: UserServicesProtocol
    
    init(service: UserServicesProtocol) {
        self.service = service
    }
    
    
    func load() async {
        state = .loading
        do {
            let users =  try await service.fetchUsers()
            state  = .sucess(users)
            
        } catch {
            
            state = .failure(error.localizedDescription)
        }
    }
}
