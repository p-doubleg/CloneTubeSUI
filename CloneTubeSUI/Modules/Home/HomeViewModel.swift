//
//  HomeViewModel.swift
//  CloneTubeSUI
//
//  Created by George Partskhaladze on 28.10.25.
//

import Foundation

final class HomeViewModel: ObservableObject {
    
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
}
