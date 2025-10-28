//
//  ShortsPreviewView.swift
//  CloneTubeSUI
//
//  Created by George Partskhaladze on 28.10.25.
//

import SwiftUI

struct ShortsPreviewView: View {
    
    let video: Video
    
    var body: some View {
        ZStack {
            Image(ImageAssets.shortsTumbnailPlaceholder.rawValue)
                .resizable()
                .frame(width: 150, height: 250)
                .scaledToFill()
                .clipped()
            
            VStack {
                VStack(alignment: .leading) {
                    HStack {
                        Spacer()
                        Image(ImageAssets.moreVertcal.rawValue)
                    }
                    Spacer()
                    Text(video.title)
                        .font(.system(size: 12, weight: .medium))
                        .lineLimit(3)
                    Text(video.formattedViewCount)
                        .font(.system(size: 10, weight: .medium))
                }
                .foregroundColor(.white)
                .padding(.horizontal, 8)
                .padding(.vertical, 12)
            }
            .frame(width: 150, height: 250)
        }
    }
}
