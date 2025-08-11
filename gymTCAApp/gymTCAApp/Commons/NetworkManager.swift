//
//  NetworkManager.swift
//  gymTCAApp
//
//  Created by Emmanuel Zambrano on 5/08/25.
//

import Foundation

class NetworkManager {
    
    static let shared = NetworkManager()
    
    private init() {}
    
    func fetchData<T: Codable>(url: String) async throws -> T {
        let (data, _) = try await URLSession.shared
            .data(from: URL(string: url)!)
        let decoder = JSONDecoder()
        return try decoder.decode(T.self, from: data)
    }
    
    func fetchRawData(url: String) async throws -> Data {
        let (data, _) = try await URLSession.shared
            .data(from: URL(string: url)!)
        print("-----------DATA-----------")
        return data
    }
    
    
}
