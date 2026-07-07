import Foundation


//
//  Untitled.swift
//  testing
//
//  Created by Ratnakaram Rama Narasimha Raju on 21/06/26.
//

enum ApiError: LocalizedError {
    
    case baseURL, baseResponse, decoeding
    
    var errorDescription: String? {
        switch self {
        case .baseURL:
            return "Base URL is not set"
        case .baseResponse:
            return "Base response is not set"
        case .decoeding:
            return "Decoding failed"
        }
    }
}
