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
            scrollView
        }
        .background(Color(.systemBackground))
        .onAppear(perform: viewModel.onAppear)
    }
    
    private var scrollView: some View {
        ScrollView {
            shortsScrollView
            videoListView
        }
    }
    
    private var videoListView: some View {
        LazyVStack(spacing: 6) {
            ForEach(viewModel.videos) { video in
                VideoPreviewView(video: video)
            }
        }
    }
    
    private var shortsScrollView: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack {
                ForEach(viewModel.videos) { video in
                    ShortsPreviewView(video: video)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 20)
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
