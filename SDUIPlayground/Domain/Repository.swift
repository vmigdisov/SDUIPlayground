//
//  Repository.swift
//  SDUIPlayground
//
//  Created by Vsevolod Migdisov on 27.11.2026.
//

import Foundation

protocol ScreenRepository {
    func screen(id: String, url: URL, version: Int) async throws -> Screen?
}
