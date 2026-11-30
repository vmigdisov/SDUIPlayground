//
//  GetScreenUseCase.swift
//  SDUIPlayground
//
//  Created by Vsevolod Migdisov on 27.11.2026.
//

import Foundation

protocol GetScreenUseCase {
    func callAsFunction(id: String, url: URL, version: Int) async throws -> Screen?
}

final class GetScreenUseCaseImpl: GetScreenUseCase {
    
    private let repository: ScreenRepository
    
    init(repository: ScreenRepository) {
        self.repository = repository
    }
    
    func callAsFunction(id: String, url: URL, version: Int) async throws -> Screen? {
        try await repository.screen(id: id, url: url, version: version)
    }
}
