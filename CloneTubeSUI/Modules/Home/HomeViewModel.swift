//
//  HomeViewModel.swift
//  CloneTubeSUI
//
//  Created by George Partskhaladze on 28.10.25.
//

import Foundation
import SwiftUI

final class HomeViewModel: ObservableObject {
    
    @Published var filter: VideoCategory = .all
    @Published var videos: [Video] = []
    @Published var shorts: [Video] = []
    
    private let networkService: NetworkServicing = MockNetworkService()
    
    func onAppear() {
        fetchData(.all)
    }
    
    func onFilterTap(_ category: VideoCategory) {
        withAnimation {
            filter = category
        }
        fetchData(filter)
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
    
    private func fetchData(_ category: VideoCategory) {
        Task {
            do {
                let fetchedVideos = try await networkService.fetchVideos(category)
                let fetchedShorts = try await networkService.fetchShorts(category)
                await MainActor.run {
                    withAnimation {
                        videos = fetchedVideos
                        shorts = fetchedShorts
                    }
                }
            } catch {
                print(error)
            }
        }
    }
}
