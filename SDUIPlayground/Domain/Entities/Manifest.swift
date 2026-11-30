//
//  Manifest.swift
//  SDUIPlayground
//
//  Created by Vsevolod Migdisov on 28.11.2026.
//

import Foundation

struct Manifest: Decodable, Sendable {
    let version: Int
    let entry: String
    let screens: [ScreenEntry]

    struct ScreenEntry: Decodable, Sendable {
        let id: String
        let path: String
        let version: Int
    }
}
