//
//  UIKitButton.swift
//  HomeWork1
//
//  Created by Ilnur on 07.05.2026.
//

import SwiftUI
import UIKit

struct UIKitButton: UIViewRepresentable {
    let title: String
    var subtitle: String? = nil
    var systemImage: String? = nil
    let action: () -> Void
    
    func makeUIView(context: Context) -> IconButton {
        IconButton()
    }
    
    func updateUIView(
        _ uiView: IconButton,
        context: Context
    ) {
        uiView.configure(
            title: title,
            subtitle: subtitle,
            icon: systemImage
        )
        uiView.onTap = action
    }
    
    func sizeThatFits(
        _ proposal: ProposedViewSize,
        uiView: IconButton,
        context: Context
    ) -> CGSize? {
        let width = max(proposal.width ?? UIView.layoutFittingExpandedSize.width, 1)
        let fitted = uiView.systemLayoutSizeFitting(
            CGSize(width: width, height: 0),
            withHorizontalFittingPriority: .required,
            verticalFittingPriority: .fittingSizeLevel
        )
        return CGSize(width: width, height: max(fitted.height, 0))
    }
}

#Preview {
    UIKitButton(
        title: "Открыть SwiftUI",
        subtitle: "Перейти на второй таб",
        systemImage: "arrow.right.circle.fill"
    ) {
        print("tapped")
    }
    .padding()
}
