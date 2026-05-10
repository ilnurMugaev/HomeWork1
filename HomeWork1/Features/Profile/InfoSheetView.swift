//
//  InfoSheetView.swift
//  HomeWork1
//
//  Created by Ilnur on 07.05.2026.
//

import SwiftUI

struct InfoSheetView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    Image(systemName: "checkmark.seal.fill")
                        .font(.system(size: 100))
                        .foregroundStyle(.green)
                        .padding(.top, 40)
                        
                    Text("Это модальное окно")
                        .font(.title)
                        .bold()
                        
                    Text("Закрой его свайпом вниз или кнопкой «Закрыть»")
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.secondary)
                        .padding(.horizontal)
                }
                .frame(maxWidth: .infinity)
                .padding()
            }
            .scrollBounceBehavior(.basedOnSize)
            .scrollIndicators(.hidden)
            .navigationTitle("Модальное окно")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Закрыть") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    InfoSheetView()
}
