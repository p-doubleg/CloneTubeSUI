//
//  TopBarView.swift
//  CloneTubeSUI
//
//  Created by George Partskhaladze on 28.10.25.
//

import SwiftUI

struct TopBarView: View {
    
    let onAction: (TopBarAction) -> Void
    
    var body: some View {
        HStack(spacing: Layout.horizontalSpacing) {
            Button(action: { onAction(.logoTapped) }) {
                Image(ImageAssets.youtubeLogo.rawValue)
                    .resizable()
                    .scaledToFit()
                    .frame(height: Layout.logoHeight)
            }
            
            Spacer()
            
            HStack(spacing: Layout.iconSpacing) {
                TopBarButton(image: .castIcon, action: .castTapped, onAction: onAction)
                TopBarButton(image: .notificationIcon, action: .notificationsTapped, onAction: onAction)
                TopBarButton(image: .searchIcon, action: .searchTapped, onAction: onAction)
                TopBarButton(image: .profileIcon, action: .profileTapped, onAction: onAction)
            }
        }
        .padding(.horizontal, Layout.horizontalPadding)
        .padding(.vertical, Layout.verticalPadding)
    }
}

private struct TopBarButton: View {
    let image: ImageAssets
    let action: TopBarAction
    let onAction: (TopBarAction) -> Void
    
    var body: some View {
        Button(action: { onAction(action) }) {
            Image(image.rawValue)
                .resizable()
                .scaledToFit()
                .frame(height: Layout.iconHeight)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

private enum Layout {
    static let horizontalPadding: CGFloat = 12
    static let verticalPadding: CGFloat = 10
    static let horizontalSpacing: CGFloat = 12
    static let iconSpacing: CGFloat = 16
    static let logoHeight: CGFloat = 24
    static let iconHeight: CGFloat = 22
}

enum TopBarAction {
    case logoTapped, castTapped, notificationsTapped, searchTapped, profileTapped
}
