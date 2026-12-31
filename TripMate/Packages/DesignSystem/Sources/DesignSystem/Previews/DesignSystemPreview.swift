//
//  DesignSystemPreview.swift
//  DesignSystem
//
//  Created by Арина Петрожицкая on 30.12.2026.
//

import SwiftUI

struct DesignSystemPreview: View{
    private let colors: [(name: String, color: Color)] = [
        ("Screen Background", .screenBackground),
        ("Card Background", .cardBackground),
        ("Secondary Background", .secondaryBackground),
        ("Primary Text", .primaryText),
        ("Secondary Text", .secondaryText),
        ("Primary Action", .primaryActionBackground),
        ("On Primary Action", .onPrimaryAction),
        ("Selection", .selectionBackground),
        ("Divider", .divider),
        ("Error", .errorForeground),
        ("Interactive", .interactiveForeground),
        ("Activity Category", .activityCategoryAccent),
        ("Food Category Accent", .foodCategoryAccent),
        ("Food Category Background", .foodCategoryBackground),
        ("Shopping Category", .shoppingCategoryAccent),
        ("Transport Category", .transportCategoryAccent),
        ("Other Category", .otherCategoryAccent),
        ("Gallery Background", .galleryBackground),
    ]
    
    private let spacings: [CGFloat] = [
        DSSpacing.space2,
        DSSpacing.space4,
        DSSpacing.space6,
        DSSpacing.space8,
        DSSpacing.space10,
        DSSpacing.space12,
        DSSpacing.space14,
        DSSpacing.space16,
        DSSpacing.space18,
        DSSpacing.space20,
        DSSpacing.space22,
        DSSpacing.space24,
        DSSpacing.space28,
        DSSpacing.space32
    ]
    
    private let cornerRadiuses: [CGFloat] = [
        DSCornerRadius.radius4,
        DSCornerRadius.radius8,
        DSCornerRadius.radius12,
        DSCornerRadius.radius16,
        DSCornerRadius.radius20,
        DSCornerRadius.radius24,
        DSCornerRadius.radius32
    ]
    
    var body: some View{
        ScrollView{
            VStack(alignment: .leading, spacing: DSSpacing.space32){
                colorsSection
                typographySection
                spacingSection
                cornerRadiusSection
            }
        }
    }
    
    private var colorsSection: some View{
        VStack(alignment: .leading, spacing: DSSpacing.space16){
            Text("Colors")
                .dsTypography(.section)
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 100,))], spacing: DSSpacing.space16){
                ForEach(colors, id: \.name){ item in
                    VStack(alignment: .leading, spacing: DSSpacing.space6){
                        RoundedRectangle(cornerRadius: DSCornerRadius.radius12)
                            .fill(item.color)
                            .frame(height: 60)
                            .overlay {
                                RoundedRectangle( cornerRadius: DSCornerRadius.radius12)
                                    .strokeBorder( Color.divider, lineWidth: 1)
                            }
                        Text(item.name)
                            .dsTypography(.caption)
                    }
                }
            }
        }
        .padding(DSSpacing.space16)
    }
    
    private var typographySection: some View {
        VStack(alignment: .leading, spacing: DSSpacing.space20) {
            Text("Typography")
                .dsTypography(.section)

            ForEach(DSTypography.allCases, id: \.self) { style in
                VStack(alignment: .leading, spacing: DSSpacing.space4) {
                    Text(style.rawValue.capitalized)
                        .dsTypography(.caption)
                        .foregroundStyle( Color.secondaryText)

                    Text(sampleText(for: style))
                        .dsTypography(style)
                }
                Divider()
            }
        }
        .padding(DSSpacing.space16)
    }
    
    private var spacingSection: some View {
        VStack( alignment: .leading, spacing: DSSpacing.space16) {
            Text("Spacing")
                .dsTypography(.section)

            ForEach(spacings, id: \.self) { spacing in
                HStack(spacing: DSSpacing.space16) {
                    Text("Space \(Int(spacing))")
                        .dsTypography(.detail)
                    Spacer(minLength: DSSpacing.space8)
                    RoundedRectangle( cornerRadius: DSCornerRadius.radius4)
                        .fill(Color.primaryActionBackground)
                        .frame(width: spacing * 3, height: 16)
                }
            }
        }
        .padding(DSSpacing.space16)
    }

    private var cornerRadiusSection: some View {

        VStack(
            alignment: .leading,
            spacing: DSSpacing.space16
        ) {
            Text("Corner Radius")
            
            LazyVGrid( columns: [GridItem(.adaptive(minimum: 60))], spacing: DSSpacing.space16) {
                ForEach(cornerRadiuses, id: \.self) { cornerRadius in
                    VStack(
                        spacing: DSSpacing.space8
                    ) {
                        RoundedRectangle(
                            cornerRadius: cornerRadius
                        )
                        .fill(Color.selectionBackground)
                        .frame(height: 70)
                        .overlay {
                            RoundedRectangle( cornerRadius: cornerRadius)
                                .strokeBorder( Color.primaryActionBackground, lineWidth: 1)
                        }

                        Text("\(Int(cornerRadius)) pt")
                            .dsTypography(.caption)
                    }
                }
            }
        }
        .padding(DSSpacing.space16)
    }
    
    private func sampleText( for style: DSTypography) -> String {
        switch style {
        case .metric: "€480"
        case .display: "Rome, Italy"
        case .title: "My Trips"
        case .heading: "Trip dates"
        case .section: "Popular in Rome"
        case .lead: "Trevi Fountain"
        case .action: "Create Trip"
        case .body: "Open 24 hours"
        case .row: "Breakfast at Tazza d’Oro"
        case .detail: "May 14–18, 2027"
        case .link: "Get Directions"
        case .note: "8 min walk"
        case .tag: "In 2 days"
        case .caption: "Piazza di Trevi"
        case .micro: "Landmark · 45 min · Free"
        case .tab: "Explore"
        }
    }
}

#Preview("Light Mode") {
    DesignSystemPreview()
        .preferredColorScheme(.light)
        .dynamicTypeSize(.large)
}

#Preview("Dark Mode") {
    DesignSystemPreview()
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.large)
}

#Preview("Light — Accessibility") {
    DesignSystemPreview()
        .preferredColorScheme(.light)
        .dynamicTypeSize(.accessibility3)
}

#Preview("Dark — Accessibility") {
    DesignSystemPreview()
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility3)
}
