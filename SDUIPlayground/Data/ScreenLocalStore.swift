//
//  ScreenLocalStore.swift
//  SDUIPlayground
//
//  Created by Vsevolod Migdisov on 30.11.2026.
//

import Foundation
import SwiftData

nonisolated protocol LocalStore: Sendable {
    func cached(id: String) async throws -> (version: Int, json: Data)?
    func save(id: String, version: Int, json: Data) async throws
}

@ModelActor
actor ScreenLocalStore: LocalStore {
    
    func cached(id: String) async throws -> (version: Int, json: Data)? {
        var descriptor = FetchDescriptor<CachedScreen>(predicate: #Predicate { $0.id == id })
        descriptor.fetchLimit = 1
        return try modelContext.fetch(descriptor).first.map { ($0.version, $0.json) }
    }

    func save(id: String, version: Int, json: Data) async throws {
        modelContext.insert(CachedScreen(id: id, version: version, json: json))
        try modelContext.save()
    }
}
