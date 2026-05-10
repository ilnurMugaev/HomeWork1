//
//  HomeView.swift
//  HomeWork1
//
//  Created by Ilnur on 07.05.2026.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var appState: AppState

    private let targetItem: Item? = ItemsRepository.item(withID: 3)

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                Image(systemName: "globe.europe.africa.fill")
                    .font(.system(size: 80))
                    .foregroundStyle(.tint)

                Text("Добро пожаловать!")
                    .font(.largeTitle)
                    .bold()

                Text("Это первый таб приложения.\nКнопка ниже переключит на «Список» и откроет детальный экран")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)
            }
            .padding(.vertical, 32)
        }
        .scrollBounceBehavior(.basedOnSize)
        .scrollIndicators(.hidden)
        .safeAreaInset(edge: .bottom) {
            if let targetItem {
                Button {
                    appState.openInCatalog(targetItem)
                } label: {
                    Label("Открыть «\(targetItem.title)»", systemImage: "arrow.right.circle.fill")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.tint, in: RoundedRectangle(cornerRadius: 14))
                        .foregroundStyle(.white)
                }
                .padding(.horizontal)
                .padding(.bottom, 16)
            }
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AppState())
}
