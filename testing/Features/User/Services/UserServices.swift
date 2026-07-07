//
//  UserServices.swift
//  testing
//
//  Created by Ratnakaram Rama Narasimha Raju on 21/06/26.
//

import Foundation


protocol UserServicesProtocol {
    func fetchUsers() async throws -> [User]
}


struct UserServices: UserServicesProtocol {
    
    private let clinet: NetworkClientProtcol
    
    init(clinet: NetworkClientProtcol) {
        self.clinet = clinet
    }
    
    func fetchUsers() async throws -> [User] {
        try await clinet.request("users")
    }
}
