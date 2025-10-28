//
//  ShortsViewModel.swift
//  CloneTubeSUI
//
//  Created by George Partskhaladze on 28.10.25.
//

import Foundation
import SwiftUI

final class ShortsViewModel: ObservableObject {
    @Published var shorts: [Video] = []
    
    private let networkService: NetworkServicing = MockNetworkService()
    
    func onAppear() {
        fetchData(.all)
    }
    
    private func fetchData(_ category: VideoCategory) {
        Task {
            do {
                let fetchedShorts = try await networkService.fetchShorts(category)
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
