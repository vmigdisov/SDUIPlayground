//
//  ScreenRepository.swift
//  SDUIPlayground
//
//  Created by Vsevolod Migdisov on 27.11.2026.
//

import Foundation

final class ScreenRepositoryImpl: ScreenRepository {
    
    let remote: any ScreenDataSource
    let local: any LocalStore
    
    init(remote: any ScreenDataSource, local: any LocalStore) {
        self.remote = remote
        self.local = local
    }

    func screen(id: String, url: URL, version: Int) async throws -> Screen? {
        let decoder = JSONDecoder()

        if let cached = try await local.cached(id: id),
           cached.version == version,
           let screen = try? decoder.decode(Screen.self, from: cached.json) {
            return screen
        }
        
        do {
            let data = try await remote.data(from: url)
            let screen = try decoder.decode(Screen.self, from: data)
            try await local.save(id: id, version: version, json: data)
            return screen
        } catch {
            print("\(error)")
        }
        
        return nil
    }
}
