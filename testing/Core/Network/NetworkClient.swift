//
//  NetworkClien.swift
//  testing
//
//  Created by Ratnakaram Rama Narasimha Raju on 21/06/26.
//

import Foundation

protocol NetworkClientProtcol {
    func request<T: Decodable>(_ path: String) async throws -> T
}


struct NetworkClient: NetworkClientProtcol {
    
    private let baseURL: URL
    private let session: URLSession
    private let decoder: JSONDecoder
    
    init(baseURL: URL, session: URLSession = .shared, decoder: JSONDecoder = JSONDecoder()) {
        self.baseURL = baseURL
        self.session = session
        self.decoder = decoder
    }
    
    func request<T: Decodable>(_ path: String) async throws -> T {
        let url = baseURL.appendingPathComponent(path)
        let (data, response) = try await session.data(from: url)
        
        
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw ApiError.baseResponse
        }
        
        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw ApiError.decoeding
        }
        
    }
}
