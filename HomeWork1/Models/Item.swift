//
//  Item.swift
//  HomeWork1
//
//  Created by Ilnur on 07.05.2026.
//

import Foundation

struct Item: Identifiable, Hashable, Decodable {
    let id: Int
    let title: String
    let subtitle: String
    let description: String
    let iconName: String
}

extension Item {
    static let preview = Item(
        id: 0,
        title: "SwiftUI",
        subtitle: "UI фреймворк",
        description: "Декларативный фреймворк для построения интерфейсов на всех платформах Apple",
        iconName: "square.stack.3d.up.fill"
    )
}
