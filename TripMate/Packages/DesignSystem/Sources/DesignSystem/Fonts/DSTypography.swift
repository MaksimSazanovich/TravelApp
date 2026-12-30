//
//  DSTypography.swift
//  DesignSystem
//
//  Created by Арина Петрожицкая on 30.12.2026.
//
import CoreGraphics
import SwiftUI

public enum DSTypography: String, CaseIterable{
    case metric
    case display
    case title
    case heading
    case section
    case lead
    case action
    case body
    case row
    case detail
    case link
    case note
    case tag
    case caption
    case micro
    case tab
    
    public var size: CGFloat {
        switch self {
        case .metric: 52
        case .display: 40
        case .title: 34
        case .heading: 26
        case .section: 22
        case .lead: 19
        case .action, .body: 17
        case .row: 16
        case .detail, .link: 15
        case .note: 14
        case .tag, .caption: 13
        case .micro: 11
        case .tab: 10
        }
    }
    
    public var lineHeight: CGFloat {
        switch self {
        case .metric: 58
        case .display: 44
        case .title: 40
        case .heading: 31
        case .section: 27
        case .lead: 24
        case .action: 22
        case .body: 23
        case .row: 21
        case .detail, .link: 20
        case .note: 19
        case .tag, .caption: 17
        case .micro: 14
        case .tab: 12
        }
    }
    
    public var tracking: CGFloat {
        switch self {
        case .metric: -2
        case .display: -1.4
        case .title: -1.05
        case .heading: -0.7
        case .section: -0.48
        case .lead: -0.36
        case .action, .body: -0.28
        case .row: -0.25
        case .detail: -0.18
        case .link: -0.16
        case .note: -0.1
        case .tag, .caption, .tab: 0
        case .micro: 0.05
        }
    }
    
    public var weight: Font.Weight {
        switch self {
        case .display, .title, .heading, .section:
            .bold

        case .body, .detail, .note, .caption:
            .regular

        default:
            .semibold
        }
    }
    
    public var relativeTextStyle: Font.TextStyle {
        switch self {
        case .metric, .display, .title:
            .largeTitle

        case .heading:
            .title

        case .section:
            .title2

        case .lead:
            .title3

        case .action, .row:
            .headline

        case .body:
            .body

        case .detail, .link:
            .subheadline

        case .note:
            .footnote

        case .tag, .caption:
            .caption

        case .micro, .tab:
            .caption2
        }
    }
    
}
