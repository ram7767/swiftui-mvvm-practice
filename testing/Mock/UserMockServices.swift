//
//  UserMockServices.swift
//  testing
//
//  Created by Ratnakaram Rama Narasimha Raju on 21/06/26.
//


struct UserMockServices: UserServicesProtocol {
    private let clinet: NetworkClientProtcol
    
    init(clinet: NetworkClientProtcol) {
        self.clinet = clinet
    }
    func fetchUsers() async throws -> [User] {
        [User(id: 1, name: "Test", email: "test@gamil.com")]
    }
}
