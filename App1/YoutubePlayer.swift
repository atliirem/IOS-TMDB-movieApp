//
//  YoutubePlayer.swift
//  App1
//
//  Created by İrem Atlı on 5.03.2026.
//

import SwiftUI

struct YoutubePlayer: View {
    let videoId: String

    var body: some View {
        ZStack {
            AsyncImage(url: URL(string: "https://img.youtube.com/vi/\(videoId)/hqdefault.jpg")) { image in
                image
                    .resizable()
                    .scaledToFit()
            } placeholder: {
                Rectangle()
                    .fill(Color.black)
                    .overlay(ProgressView())
            }

            Button {
                if let url = URL(string: "https://www.youtube.com/watch?v=\(videoId)") {
                    UIApplication.shared.open(url)
                }
            } label: {
                Image(systemName: "play.circle.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.white.opacity(0.9))
                    .shadow(radius: 5)
            }
        }
    }
}
