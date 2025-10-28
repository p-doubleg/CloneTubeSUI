//
//  CloneTubeSUIApp.swift
//  CloneTubeSUI
//
//  Created by George Partskhaladze on 28.10.25.
//

import SwiftUI

@main
struct CloneTubeSUIApp: App {
    
    init() {
        UITabBar.appearance().unselectedItemTintColor = .black
        UITabBar.appearance().tintColor = .black
    }
    
    var body: some Scene {
        WindowGroup {
            TabBarView()
        }
    }
}
