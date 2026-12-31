//
//  DSTypographyModifier.swift
//  DesignSystem
//
//  Created by Арина Петрожицкая on 30.12.2026.
//
import SwiftUI

struct DSTypographyModifier: ViewModifier{
    let style: DSTypography
    
    @ScaledMetric private var scaledSize: CGFloat
    
    init(style: DSTypography) {
        self.style = style
        _scaledSize = ScaledMetric(wrappedValue: style.size, relativeTo: style.relativeTextStyle)
    }
    
    private var scale: CGFloat{
        scaledSize / style.size
    }
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: scaledSize, weight: style.weight))
            .tracking(style.tracking * scale)
            .lineHeight(.exact(points: style.lineHeight * scale))
    }
}

public extension View{
    @MainActor
    func dsTypography(_ style: DSTypography) -> some View{
        modifier(DSTypographyModifier(style: style))
    }
}
