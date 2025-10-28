//
//  ShortsView.swift
//  CloneTubeSUI
//
//  Created by George Partskhaladze on 28.10.25.
//

import SwiftUI

struct ShortsView: View {
    
    @Binding var selectedTab: TabBarItem
    @StateObject private var viewModel = ShortsViewModel()
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            LazyVStack(spacing: 0) {
                ForEach(viewModel.shorts) { video in
                    ShortsFullScreenView(video: video, selectedTab: $selectedTab)
                        .frame(width: UIScreen.main.bounds.width,
                               height: UIScreen.main.bounds.height)
                        .clipped()
                }
            }
        }
        .scrollTargetBehavior(.paging)
        .ignoresSafeArea()
        .onAppear(perform: viewModel.onAppear)
    }
}
