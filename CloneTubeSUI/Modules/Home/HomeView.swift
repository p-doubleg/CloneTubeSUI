//
//  HomeView.swift
//  CloneTubeSUI
//
//  Created by George Partskhaladze on 28.10.25.
//

import SwiftUI

struct HomeView: View {
    
    @StateObject private var viewModel = HomeViewModel()
    
    var body: some View {
        VStack(spacing: 0) {
            TopBarView(onAction: viewModel.handleTopBarAction)
            videoScrollView
        }
        .background(Color(.systemBackground))
        .onAppear(perform: viewModel.onAppear)
    }
    
    private var videoScrollView: some View {
        ScrollView {
            LazyVStack(spacing: 6) {
                ForEach(viewModel.videos) { video in
                    VideoPreviewView(video: video)
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
