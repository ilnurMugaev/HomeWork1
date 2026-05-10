//
//  ItemDetailView.swift
//  HomeWork1
//
//  Created by Ilnur on 07.05.2026.
//

import SwiftUI

struct ItemDetailView: View {
    let item: Item
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Image(systemName: item.iconName)
                    .font(.system(size: 100))
                    .foregroundStyle(.tint)
                    .padding(.top, 32)
                    
                Text(item.title)
                    .font(.largeTitle)
                    .bold()
                    
                Text(item.subtitle)
                    .font(.title3)
                    .foregroundStyle(.secondary)
                    
                Text(item.description)
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                    .padding(.top, 8)
            }
            .frame(maxWidth: .infinity)
            .padding()
        }
        .scrollIndicators(.hidden)
        .navigationTitle(item.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ItemDetailView(item: .preview)
    }
}
