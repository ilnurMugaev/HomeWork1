//
//  ProfileView.swift
//  HomeWork1
//
//  Created by Ilnur on 07.05.2026.
//

import SwiftUI

struct ProfileView: View {
    @State private var isInfoSheetPresented: Bool = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 80))
                    .foregroundStyle(.tint)
                    
                Text("Профиль")
                    .font(.largeTitle)
                    .bold()
                    
                Text("Нажми на кнопку ниже, чтобы открыть модальное окно")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)
            }
            .padding(.vertical, 32)
        }
        .scrollBounceBehavior(.basedOnSize)
        .scrollIndicators(.hidden)
        .safeAreaInset(edge: .bottom) {
            Button {
                isInfoSheetPresented = true
            } label: {
                Label("Открыть модальное окно", systemImage: "rectangle.portrait.and.arrow.right")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.tint, in: RoundedRectangle(cornerRadius: 14))
                    .foregroundStyle(.white)
            }
            .padding(.horizontal)
            .padding(.bottom, 16)
        }
        .sheet(isPresented: $isInfoSheetPresented) {
            InfoSheetView()
        }
    }
}

#Preview {
    ProfileView()
}
