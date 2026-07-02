//
//  VideoView.swift
//  rosemary-app
//
//  Created by Erin Albright Poulsen on 7/2/26.
//

import SwiftUI
import AVKit

struct VideoPlayerView: View {
   
    private var player: AVPlayer {
        if let url = Bundle.main.url(forResource: "rosevideo", withExtension: "MP4") {
            return AVPlayer(url: url)
        }
        return AVPlayer()
    }

    var body: some View {
        VideoPlayer(player: player)
            .frame(height: 700)
            .onAppear {
                player.play()
            }
    }
}
#Preview {
    VideoPlayerView()
}
