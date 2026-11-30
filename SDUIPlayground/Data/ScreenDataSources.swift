//
//  ScreenDataSources.swift
//  SDUIPlayground
//
//  Created by Vsevolod Migdisov on 27.11.2026.
//

import Foundation
import SwiftData

protocol ScreenDataSource {
    func data(from url: URL) async throws -> Data
}

final class RemoteScreenDataSource: ScreenDataSource {
    
    func data(from url: URL) async throws -> Data {
        let (data, response) = try await URLSession.shared.data(from: url)

        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode)
        else { throw URLError(.badServerResponse) }

        return data
    }
}

final class MockScreenDataSource: ScreenDataSource {
    
    func data(from url: URL) async throws -> Data {
        guard let url = URL(string: ""), let data = try? Data(contentsOf: url)
        else { throw URLError(.badServerResponse) }
        return data
    }
}
