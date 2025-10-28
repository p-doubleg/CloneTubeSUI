//
//  VideoPreviewView.swift
//  CloneTubeSUI
//
//  Created by George Partskhaladze on 28.10.25.
//

import SwiftUI

struct VideoPreviewView: View {
    let video: Video
    
    var body: some View {
        VStack {
            Image(ImageAssets.videoTumbnailPlaceholder.rawValue)
                .resizable()
                .scaledToFill()
                .frame(width: UIScreen.main.bounds.width,
                       height: UIScreen.main.bounds.width * 9 / 16)
                .clipped()
            
            HStack(alignment: .top, spacing: 12) {
                Image(ImageAssets.profilePlaceholder.rawValue)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 36, height: 36)
                    .clipShape(Circle())
                VStack(alignment: .leading, spacing: 4) {
                    Text(video.title)
                        .font(.system(size: 14, weight: .medium))
                        .lineLimit(2)
                    HStack() {
                        Text(video.formattedViewCount)
                        Text(video.timeAgoText)
                    }
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
                    
                }
                Spacer()
                Button(action: {}) {
                    Image(ImageAssets.moreVertcal.rawValue)
                }
            }
            .padding(.vertical, 14)
            .padding(.horizontal, 12)
        }
    }
}
