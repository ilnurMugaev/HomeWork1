//
//  HomeWork1App.swift
//  HomeWork1
//
//  Created by Ilnur on 07.05.2026.
//

import SwiftUI

@main
struct HomeWork1App: App {
    @StateObject private var appState = AppState()
    
    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environmentObject(appState)
        }
    }
}
