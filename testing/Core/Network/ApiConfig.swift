//
//  ApiConfig.swift
//  testing
//
//  Created by Ratnakaram Rama Narasimha Raju on 21/06/26.
//

import Foundation

struct ApiConfig {
    let baseURL: URL

    static let live = ApiConfig(baseURL: URL(string: "https://jsonplaceholder.typicode.com")!)
}
