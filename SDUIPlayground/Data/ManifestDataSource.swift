//
//  ManifestDataSource.swift
//  SDUIPlayground
//
//  Created by Vsevolod Migdisov on 28.11.2026.
//

import Foundation

final class ManifestDataSource: ScreenDataSource {
    
    func data(from url: URL) async throws -> Data {
        let (data, response) = try await URLSession.shared.data(from: url)

        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode)
        else { throw URLError(.badServerResponse) }

        return data
    }
}
