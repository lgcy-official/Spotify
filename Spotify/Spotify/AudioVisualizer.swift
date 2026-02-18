//
//  AudioVisualizer.swift
//  Spotify
//
//  Created by Vince Russo on 1/6/25.
//

import SwiftUI
import AVFoundation

struct AudioVisualizer: View {
    @ObservedObject var audioPlayer: AudioPlayer
    private let numberOfBars = 27  // Increased for wider screens
    private let minBarHeight: CGFloat = 3
    private let maxBarHeight: CGFloat = 40  // Reduced for more subtle effect
    
    @State private var barHeights: [CGFloat] = []
    @State private var timer: Timer?
    
    var body: some View {
        HStack(spacing: 3) {  // Reduced spacing for more bars
            ForEach(0..<numberOfBars, id: \.self) { index in
                RoundedRectangle(cornerRadius: 2)
                    .fill(Color.green.opacity(0.8))  // Matching your app's green theme
                    .frame(width: 3, height: barHeights[safe: index] ?? minBarHeight)
                    .animation(.spring(response: 0.3, dampingFraction: 0.5, blendDuration: 0), value: barHeights[safe: index])
            }
        }
        .frame(height: maxBarHeight)
        .onAppear {
            setupBars()
            startVisualization()
        }
        .onDisappear {
            stopVisualization()
        }
        .onChange(of: audioPlayer.isPlaying) { isPlaying in
            if isPlaying {
                startVisualization()
            } else {
                stopVisualization()
            }
        }
    }
    
    private func setupBars() {
        barHeights = Array(repeating: minBarHeight, count: numberOfBars)
    }
    
    private func startVisualization() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            if audioPlayer.isPlaying {
                updateBars()
            }
        }
    }
    
    private func stopVisualization() {
        timer?.invalidate()
        timer = nil
        withAnimation(.easeOut(duration: 0.5)) {
            barHeights = Array(repeating: minBarHeight, count: numberOfBars)
        }
    }
    
    private func updateBars() {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.5, blendDuration: 0)) {
            barHeights = (0..<numberOfBars).map { _ in
                CGFloat.random(in: minBarHeight...maxBarHeight)
            }
        }
    }
}

// Extension to safely access array elements
extension Array {
    subscript(safe index: Index) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
}

