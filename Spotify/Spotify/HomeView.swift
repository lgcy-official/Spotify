//
//  HomeView.swift
//  Spotify
//
//  Created by Vince Russo on 12/23/24.
//


import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // Top navigation bar
                    HStack {
                        Circle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(width: 36, height: 36)
                            .overlay(Text("Z").font(.headline).foregroundColor(.black))
                        
                        Spacer()
                        
                        Text("Music")
                            .font(.headline)
                            .bold()
                            .foregroundColor(.green)
                        
                        Spacer()
                        
                        Image(systemName: "bell.fill")
                            .font(.title3)
                            .foregroundColor(.white)
                    }
                    .padding(.horizontal)
                    .padding(.top, 16)
                    
                    // Category filter buttons
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            FilterButton(title: "All", isSelected: false)
                            FilterButton(title: "Music", isSelected: true)
                            FilterButton(title: "Podcasts", isSelected: false)
                            FilterButton(title: "Audiobooks", isSelected: false)
                            FilterButton(title: "Wellness", isSelected: false)
                        }
                        .padding(.horizontal)
                    }
                    
                    // Your Top Mixes Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Your Top Mixes")
                            .font(.title2)
                            .bold()
                            .foregroundColor(.white)
                            .padding(.horizontal)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                NavigationLink(
                                    destination: PlayerView(
                                        title: "Mega Hit Mix",
                                        artist: "Various Artists",
                                        albumImage: "lgcyoriginals4",
                                        songURL: "https://drive.google.com/uc?export=download&id=1LiwH7PTpGuzsuLrYRKXFHwqGvwM52sfC"
                                    )
                                ) {
                                    MixCard(imageName: "lgcyoriginals4", title: "Mega Hit Mix")
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    
                    // Recommended for Today Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Recommended for today")
                            .font(.title2)
                            .bold()
                            .foregroundColor(.white)
                            .padding(.horizontal)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                NavigationLink(
                                    destination: PlayerView(
                                        title: "Hurts Me",
                                        artist: "Unknown Artist",
                                        albumImage: "Hiphop",
                                        songURL: "https://drive.google.com/uc?export=download&id=1LiwH7PTpGuzsuLrYRKXFHwqGvwM52sfC"
                                    )
                                ) {
                                    RecommendedCard(imageName: "Hiphop", title: "Hurts Me")
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                }
                .padding(.bottom, 24)
            }
            .background(Color.black.edgesIgnoringSafeArea(.all))
        }
    }
}

struct FilterButton: View {
    let title: String
    let isSelected: Bool
    
    var body: some View {
        Text(title)
            .font(.subheadline)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(isSelected ? Color.green : Color.gray.opacity(0.2))
            .cornerRadius(16)
            .foregroundColor(isSelected ? .black : .white)
    }
}

struct MixCard: View {
    let imageName: String
    let title: String
    
    var body: some View {
        VStack(alignment: .leading) {
            Image(imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 150, height: 150)
                .cornerRadius(12)
            
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
                .lineLimit(1)
                .padding(.top, 8)
        }
        .frame(width: 150)
    }
}

struct RecommendedCard: View {
    let imageName: String
    let title: String
    
    var body: some View {
        VStack {
            Image(imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 120, height: 120)
                .cornerRadius(8)
            
            Text(title)
                .font(.subheadline)
                .foregroundColor(.white)
                .lineLimit(1)
                .padding(.top, 4)
        }
        .frame(width: 120)
    }
}
