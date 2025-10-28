//
//  HomeViewModel.swift
//  CloneTubeSUI
//
//  Created by George Partskhaladze on 28.10.25.
//

import Foundation
import SwiftUI

final class HomeViewModel: ObservableObject {
    
    @Published var videos: [Video] = []
    @Published var shorts: [Video] = []
    
    private let networkService: NetworkServicing = MockNetworkService()
    
    func onAppear() {
        fetchVideos(.all)
        fetchShorts(.all)
    }
    
    func handleTopBarAction(_ action: TopBarAction) {
        switch action {
        case .logoTapped:
            print("Navigate to Home or refresh feed")
        case .castTapped:
            print("Open cast device picker")
        case .notificationsTapped:
            print("Show notifications screen")
        case .searchTapped:
            print("Navigate to search")
        case .profileTapped:
            print("Open profile menu")
        }
    }
    
    private func fetchVideos(_ category: VideoCategory) {
        Task {
            do {
                let fetchedVideos = try await networkService.fetchVideos(category)
                await MainActor.run {
                    withAnimation {
                        videos = fetchedVideos
                    }
                }
            } catch {
                print(error)
            }
        }
    }
    
    private func fetchShorts(_ category: VideoCategory) {
        Task {
            do {
                let fetchedShorts = try await networkService.fetchVideos(category)
                await MainActor.run {
                    withAnimation {
                        shorts = fetchedShorts
                    }
                }
            } catch {
                print(error)
            }
        }
    }
}
