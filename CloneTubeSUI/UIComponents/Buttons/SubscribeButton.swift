//
//  SubscribeButton.swift
//  CloneTubeSUI
//
//  Created by George Partskhaladze on 28.10.25.
//

import SwiftUI

struct SubscribeButton: View {
    
    @State private var isSubscribed = false
    
    var body: some View {
        Button(action: {
            withAnimation(.easeInOut) {
                isSubscribed.toggle()
            }
        }) {
            Text(isSubscribed ? "Subscribed" : "Subscribe")
                .fontWeight(.bold)
                .foregroundColor(isSubscribed ? .black : .white)
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                .background(isSubscribed ? Color.gray.opacity(0.3) : Color.red)
                .cornerRadius(20)
        }
    }
}
