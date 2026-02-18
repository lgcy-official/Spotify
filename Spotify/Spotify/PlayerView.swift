//
//  PlayerView.swift
//  Spotify
//
//  Created by Vince Russo on 12/23/24.
//

import SwiftUI

struct PlayerView: View {
    let title: String
    let artist: String
    let albumImage: String
    let songURL: String
    
    @StateObject private var audioPlayer = AudioPlayer.shared
    @Environment(\.presentationMode) var presentationMode // To dismiss the view
    
    var body: some View {
        NavigationView {
            VStack(spacing: 16) {
                // Top Bar
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss() // Close player view
                    }) {
                        Image(systemName: "chevron.down")
                            .font(.title2)
                            .foregroundColor(.white)
                    }
                    
                    Spacer()
                    
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Button(action: {
                        // More options
                    }) {
                        Image(systemName: "ellipsis")
                            .font(.title2)
                            .foregroundColor(.white)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 16)
                
                // Album Art
                Image("ad")
                    .resizable()
                    .frame(width: 400, height: 465)
//                    .aspectRatio(contentMode: .fill)
                    .cornerRadius(12)
                    .padding(.horizontal, 16)
                
                // Song Info
                HStack {
                    Image("lgcyoriginals4")
                        .resizable()
                        .frame(width: 80, height: 80)
                        .aspectRatio(contentMode: .fill)
                        .cornerRadius(12)
                        .padding(.horizontal, 4)
                    
                    VStack(alignment: .center) {
                        Text(title)
                            .font(.title2)
                            .bold()
                            .foregroundColor(.white)
                        
                        Text(artist)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    .padding(.vertical)
                }
                
                // Audio Visualizer
                AudioVisualizer(audioPlayer: audioPlayer)
                    .padding(.vertical)
                
                // Playback Progress Bar
                VStack {
                    Slider(
                        value: Binding(
                            get: { audioPlayer.currentTime },
                            set: { newValue in
                                audioPlayer.currentTime = newValue
                            }
                        ),
                        in: 0...audioPlayer.duration
                    ) { editing in
                        if !editing {
                            audioPlayer.seek(to: audioPlayer.currentTime)
                        }
                    }
                    .accentColor(.green)
                    
                    HStack {
                        Text(formatTime(audioPlayer.currentTime))
                            .font(.caption)
                            .foregroundColor(.white)
                        Spacer()
                        Text(formatTime(audioPlayer.duration))
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                }
                .padding(.horizontal)
                
                // Playback Controls
                HStack(spacing: 32) {
                    Button(action: {
                        // Previous track
                    }) {
                        Image(systemName: "backward.fill")
                            .font(.largeTitle)
                            .foregroundColor(.white)
                    }
                    
                    Button(action: {
                        if audioPlayer.isPlaying {
                            audioPlayer.pause()
                        } else if let url = URL(string: songURL) {
                            audioPlayer.play(url: url)
                        }
                    }) {
                        Image(systemName: audioPlayer.isPlaying ? "pause.fill" : "play.fill")
                            .font(.largeTitle)
                            .foregroundColor(.white)
                    }
                    
                    Button(action: {
                        // Next track
                    }) {
                        Image(systemName: "forward.fill")
                            .font(.largeTitle)
                            .foregroundColor(.white)
                    }
                }
                .padding(.vertical)
                
                Spacer()
            }
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [Color.gray.opacity(0.4), Color.black]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .edgesIgnoringSafeArea(.all)
            )
        }
        .interactiveDismissDisabled(false) // Enables swipe-to-dismiss
        .navigationBarBackButtonHidden(true) // Hides the back button
    }
    
    private func formatTime(_ seconds: Double) -> String {
        let minutes = Int(seconds) / 60
        let seconds = Int(seconds) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}
