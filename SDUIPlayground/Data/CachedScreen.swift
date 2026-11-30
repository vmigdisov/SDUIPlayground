//
//  CachedScreen.swift
//  SDUIPlayground
//
//  Created by Vsevolod Migdisov on 28.11.2026.
//

import Foundation
import SwiftData

@Model
final class CachedScreen {
    @Attribute(.unique) var id: String
    var version: Int
    @Attribute(.externalStorage) var json: Data

    init(id: String, version: Int, json: Data) {
        self.id = id
        self.version = version
        self.json = json
    }
}
