//
//  CatalogView.swift
//  HomeWork1
//
//  Created by Ilnur on 07.05.2026.
//

import SwiftUI

struct CatalogView: View {
    @EnvironmentObject private var appState: AppState
    
    private let items: [Item] = ItemsRepository.all
    
    var body: some View {
        NavigationStack(path: $appState.catalogPath) {
            List(items) { item in
                NavigationLink(value: item) {
                    CatalogItemRow(item: item)
                }
            }
            .navigationTitle("Список")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(for: Item.self) { item in
                ItemDetailView(item: item)
            }
        }
    }
}

#Preview {
    CatalogView()
        .environmentObject(AppState())
}
