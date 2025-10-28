//
//  TabBarView.swift
//  CloneTubeSUI
//
//  Created by George Partskhaladze on 28.10.25.
//

import SwiftUI

struct TabBarView: View {
    @State private var selectedTab: TabBarItem = .home
    
    var body: some View {
        TabView(selection: $selectedTab) {
            ForEach(TabBarItem.allCases, id: \.self) { item in
                item.view(selectedTab: $selectedTab)
                    .tabItem {
                        TabBarButton(
                            tabBarItem: item,
                            isSelected: selectedTab == item
                        )
                    }
                    .tag(item)
            }
        }
        .tint(.black)
    }
}


#Preview {
    TabBarView()
}
