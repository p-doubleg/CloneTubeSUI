//
//  TabBarButton.swift
//  CloneTubeSUI
//
//  Created by George Partskhaladze on 28.10.25.
//

import SwiftUI

struct TabBarButton: View {
    
    let tabBarItem: TabBarItem
    let isSelected: Bool
    
    
    var body: some View {
        VStack {
            
            (isSelected ? tabBarItem.selectedIcon : tabBarItem.icon)
            
            if let title = tabBarItem.title {
                Text(title)
                    .font(.system(size: 12, weight: .regular))
            }

        }
    }
}
