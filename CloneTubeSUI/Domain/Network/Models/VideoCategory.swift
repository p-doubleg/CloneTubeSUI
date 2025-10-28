//
//  VideoCategory.swift
//  CloneTube
//
//  Created by George Partskhaladze on 23.10.25.
//

enum VideoCategory: String, CaseIterable, Hashable, Identifiable {
    
    var id: String { rawValue }
    
    case all = "All"
    case gaming = "Gaming"
    case music = "Music"
    case news = "News"
    case podcasts = "Podcasts"
    case tech = "Tech"
    case entertainment = "Entertainment"
}
