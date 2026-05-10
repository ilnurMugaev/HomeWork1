//
//  AppState.swift
//  HomeWork1
//
//  Created by Ilnur on 07.05.2026.
//

import Combine
import Foundation

final class AppState: ObservableObject {
    @Published var selectedTab: AppTab = .home
    @Published var catalogPath: [Item] = []
    
    func openInCatalog(_ item: Item) {
        selectedTab = .catalog
        catalogPath = [item]
    }
}
