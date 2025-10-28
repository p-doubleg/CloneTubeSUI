//
//  ShortsFullScreenView.swift
//  CloneTubeSUI
//
//  Created by George Partskhaladze on 28.10.25.
//

import SwiftUI

struct ShortsFullScreenView: View {
    let video: Video
    @Binding var selectedTab: TabBarItem
    
    var body: some View {
        ZStack {
            Image(ImageAssets.shortsTumbnailPlaceholder.rawValue)
                .resizable()
                .scaledToFill()
                .frame(width: UIScreen.main.bounds.width,
                       height: UIScreen.main.bounds.height)
                .clipped()
            
            VStack {
                HStack {
                    Button(action: {
                        selectedTab = .home
                    }) {
                        Image(ImageAssets.arrowLeft.rawValue)
                            .resizable()
                            .frame(width: 24, height: 24)
                    }
                    Spacer()
                }
                .padding(.horizontal)
                .padding(.top, 44)
                
                Spacer()
                
                HStack(alignment: .bottom) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(video.title)
                            .font(.headline)
                            .foregroundColor(.white)
                            .lineLimit(3)
                        
                        HStack(spacing: 8) {
                            Image(ImageAssets.profilePlaceholder.rawValue)
                                .resizable()
                                .frame(width: 32, height: 32)
                                .clipShape(Circle())
                            Text(video.channel.name)
                                .font(.system(size: 14))
                                .foregroundColor(.white)
                            SubscribeButton()
                        }
                    }
                    .padding(.leading)
                    
                    Spacer()
                    
                    VStack(spacing: 20) {
                        IconButton(icon: .moreHorizontal, title: nil) { print("More tapped") }
                        IconButton(icon: .likeFilled, title: video.formattedLikeCount) { print("Like tapped") }
                        IconButton(icon: .dislikeFilled, title: "Dislike") { print("Dislike tapped") }
                        IconButton(icon: .commentsFilled, title: video.formattedCommentCount) { print("Comments tapped") }
                        IconButton(icon: .shareFilled, title: "Share") { print("Share tapped") }
                        IconButton(icon: .shortsSoundPlaceholder, title: nil) { print("Sound tapped") }
                    }
                    .padding(.trailing)
                }
                .padding(.bottom, 32)
            }
        }
        .frame(
            width: UIScreen.main.bounds.width,
            height: UIScreen.main.bounds.height
        )
        .background(Color.black)
    }
}
