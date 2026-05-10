//
//  RootTabView.swift
//  HomeWork1
//
//  Created by Ilnur on 07.05.2026.
//

import SwiftUI

struct RootTabView: View {
    @EnvironmentObject private var appState: AppState
    
    var body: some View {
        TabView(selection: $appState.selectedTab) {
            HomeView()
                .tabItem { Label("Главная", systemImage: "house.fill") }
                .tag(AppTab.home)
                
            CatalogView()
                .tabItem { Label("Список", systemImage: "list.bullet") }
                .tag(AppTab.catalog)
                
            ProfileView()
                .tabItem { Label("Профиль", systemImage: "person.crop.circle.fill") }
                .tag(AppTab.profile)
        }
    }
}

#Preview {
    RootTabView()
        .environmentObject(AppState())
}
