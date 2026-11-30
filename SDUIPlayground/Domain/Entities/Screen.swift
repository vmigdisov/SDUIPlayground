//
//  Screen.swift
//  SDUIPlayground
//
//  Created by Vsevolod Migdisov on 27.11.2026.
//

import Foundation
import SwiftData

struct Screen: Decodable, Sendable {
    let version: Int
    let id: String
    let title: String?
    let items: [Node]
}

enum NodeType: String, Decodable {
    case list
    case cell
}

enum Node: Decodable, Sendable, Identifiable {
    case list(ListNode)
    case cell(CellNode)

    var id: String {
        switch self {
        case .list(let list): list.id
        case .cell(let cell): cell.id
        }
    }

    private enum CodingKeys: String, CodingKey { case type }

    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        switch try container.decode(NodeType.self, forKey: .type) {
        case .list: self = .list(try ListNode(from: decoder))
        case .cell: self = .cell(try CellNode(from: decoder))
        }
    }
}

struct ListNode: Decodable, Sendable {
    enum Axis: String, Decodable {
        case vertical
        case horizontal
    }

    let id: String
    let axis: Axis
    let spacing: Double?
    let insets: Insets?
    let items: [Node]
}

struct Insets: Decodable, Sendable {
    let top: Double?
    let leading: Double?
    let bottom: Double?
    let trailing: Double?
}

struct CellNode: Decodable, Sendable {
    let id: String
    let kind: String
    let data: [String: String]?
    let action: Action?
}

enum Action: Decodable, Sendable {
    case navigate(screen: String)
    case deeplink(url: URL)
    case openURL(url: URL)

    private enum ActionType: String, Decodable {
        case navigate
        case deeplink
        case openURL
    }

    private enum CodingKeys: String, CodingKey { case type, screen, url }

    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        switch try container.decode(ActionType.self, forKey: .type) {
        case .navigate:
            self = .navigate(screen: try container.decode(String.self, forKey: .screen))
        case .deeplink:
            self = .deeplink(url: try container.decode(URL.self, forKey: .url))
        case .openURL:
            self = .openURL(url: try container.decode(URL.self, forKey: .url))
        }
    }
}
