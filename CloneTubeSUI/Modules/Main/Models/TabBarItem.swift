//
//  TabBarItem.swift
//  CloneTubeSUI
//
//  Created by George Partskhaladze on 28.10.25.
//

import SwiftUI

enum TabBarItem: CaseIterable {
    case home, shorts, addVideo, subscriptions, library
    
    var title: String? {
        switch self {
        case .home: return "Home"
        case .shorts: return "Shorts"
        case .addVideo: return nil
        case .subscriptions: return "Subscriptions"
        case .library: return "Library"
        }
    }
    
    var icon: Image {
        switch self {
        case .home: return Image(ImageAssets.homeOutline.rawValue)
        case .shorts: return Image(ImageAssets.shortsOutline.rawValue)
        case .addVideo: return Image(ImageAssets.addVideoOutline.rawValue)
        case .subscriptions: return Image(ImageAssets.subscriptionOutline.rawValue)
        case .library: return Image(ImageAssets.libraryOutline.rawValue)
        }
    }
    
    var selectedIcon: Image {
        switch self {
        case .home: return Image(ImageAssets.homeFilled.rawValue)
        case .shorts: return Image(ImageAssets.shortsOutline.rawValue)
        case .addVideo: return Image(ImageAssets.addVideoOutline.rawValue)
        case .subscriptions: return Image(ImageAssets.subscriptionFilled.rawValue)
        case .library: return Image(ImageAssets.libraryFilled.rawValue)
        }
    }
    
    @ViewBuilder
    var view: some View {
        switch self {
        case .home:
            Color.white
                .ignoresSafeArea()
                .overlay(Text("Home View"))
            
        case .shorts:
            Color.white
                .ignoresSafeArea()
                .overlay(Text("Shorts View"))
            
        case .addVideo:
            Color.white
                .ignoresSafeArea()
                .overlay(Text("Add Video"))
            
        case .subscriptions:
            Color.white
                .ignoresSafeArea()
                .overlay(Text("Subscriptions View"))
            
        case .library:
            Color.white
                .ignoresSafeArea()
                .overlay(Text("Library View"))
        }
    }
}
