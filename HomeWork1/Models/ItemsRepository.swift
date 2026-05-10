//
//  ItemsRepository.swift
//  HomeWork1
//
//  Created by Ilnur on 07.05.2026.
//

import Foundation

enum ItemsRepository {
    static let all: [Item] = load()
    
    static func item(withID id: Item.ID) -> Item? {
        all.first { $0.id == id }
    }
    
    private static func load() -> [Item] {
        guard let url = Bundle.main.url(forResource: "items", withExtension: "json") else {
            assertionFailure("items.json не найден в bundle")
            return []
        }
        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode([Item].self, from: data)
        } catch {
            assertionFailure("Не удалось декодировать items.json: \(error)")
            return []
        }
    }
}
