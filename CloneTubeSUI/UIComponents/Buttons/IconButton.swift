//
//  IconButton.swift
//  CloneTubeSUI
//
//  Created by George Partskhaladze on 28.10.25.
//

import SwiftUI

struct IconButton: View {
    
    let icon: ImageAssets
    let title: String?
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(icon.rawValue)
                    .foregroundColor(.white)
                
                if let title = title {
                    Text(title)
                        .font(.system(size: 12))
                        .foregroundColor(.white)
                }
            }
            .frame(minWidth: 44, minHeight: 44)
        }
    }
}
