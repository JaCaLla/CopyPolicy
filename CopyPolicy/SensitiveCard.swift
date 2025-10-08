//
//  SensitiveCard.swift
//  CP
//
//  Created by JAVIER CALATRAVA LLAVERIA on 8/10/25.
//


import SwiftUI
import UIKit

struct SensitiveCard: View {
    let title: String
    let primary: String
    let secondary: String
    let icon: String
    let isSelectable: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.title2)
                    .padding(10)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 14))
                Text(title)
                    .font(.title3.weight(.semibold))
                Spacer()
            }
            Text(primary)
                .font(.system(.title2, design: .monospaced).weight(.semibold))
                .conditionalTextSelection(isSelectable)
               // .textSelection(isSelectable ? .enabled : .disabled)
            Text(secondary)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(.regularMaterial)
                .shadow(radius: 12, y: 6)
        )
    }
}


struct ConditionalTextSelection: ViewModifier {
    let enable: Bool
    
    func body(content: Content) -> some View {
        if enable {
            content.textSelection(.enabled)
        } else {
            content
        }
    }
}

extension View {
    func conditionalTextSelection(_ enable: Bool) -> some View {
        self.modifier(ConditionalTextSelection(enable: enable))
    }
}
