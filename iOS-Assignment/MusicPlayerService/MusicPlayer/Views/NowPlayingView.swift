import SwiftUI

struct NowPlayingView: View {
    @EnvironmentObject var playerViewModel: PlayerViewModel
    @StateObject private var nowPlayingViewModel = NowPlayingViewModel()
    @State private var showFullPlayer = false
    
    var body: some View {
        if nowPlayingViewModel.hasCurrentSong {
            VStack(spacing: 0) {
                // Progress Bar
                ProgressBar(progress: nowPlayingViewModel.progress)
                    .frame(height: 2)
                
                // Mini Player
                miniPlayer
                    .onTapGesture {
                        showFullPlayer = true
                    }
            }
            .background(
                RoundedRectangle(cornerRadius: 0)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.black.opacity(0.8),
                                Color.purple.opacity(0.6)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 0)
                            .stroke(Color.white.opacity(0.1), lineWidth: 1)
                    )
            )
            .sheet(isPresented: $showFullPlayer) {
                FullPlayerView()
                    .environmentObject(playerViewModel)
            }
        }
    }
    
    private var miniPlayer: some View {
        HStack(spacing: 15) {
            // Album Art
            RoundedRectangle(cornerRadius: 8)
                .fill(
                    LinearGradient(
                        colors: [Color.purple.opacity(0.7), Color.blue.opacity(0.5)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 40, height: 40)
                .overlay(
                    Image(systemName: "music.note")
                        .foregroundColor(.white)
                        .font(.system(size: 16))
                )
            
            // Song Info
            VStack(alignment: .leading, spacing: 2) {
                Text(nowPlayingViewModel.displayTitle)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                    .lineLimit(1)
                
                Text(nowPlayingViewModel.displayArtist)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.gray)
                    .lineLimit(1)
            }
            
            Spacer()
            
            // Controls
            HStack(spacing: 20) {
                // Previous Button
                Button(action: nowPlayingViewModel.playPrevious) {
                    Image(systemName: "backward.fill")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.white)
                }
                
                // Play/Pause Button
                Button(action: nowPlayingViewModel.togglePlayPause) {
                    Image(systemName: nowPlayingViewModel.playPauseIcon)
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(nowPlayingViewModel.playPauseColor)
                }
                
                // Next Button
                Button(action: nowPlayingViewModel.playNext) {
                    Image(systemName: "forward.fill")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.white)
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
    }
}

struct FullPlayerView: View {
    @EnvironmentObject var playerViewModel: PlayerViewModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [
                    Color.black.opacity(0.95),
                    Color.purple.opacity(0.8),
                    Color.blue.opacity(0.6)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                // Header
                header
                
                // Album Art
                albumArt
                
                // Song Info
                songInfo
                
                // Progress Bar
                progressSection
                
                // Controls
                PlayerControls()
                    .environmentObject(playerViewModel)
                
                // Queue Button
                queueButton
                
                Spacer()
            }
            .padding(.horizontal, 30)
            .padding(.top, 50)
        }
    }
    
    private var header: some View {
        HStack {
            Button(action: { dismiss() }) {
                Image(systemName: "chevron.down")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.white)
            }
            
            Spacer()
            
            Text("Now Playing")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
            
            Spacer()
            
            Button(action: {}) {
                Image(systemName: "ellipsis")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.white)
            }
        }
    }
    
    private var albumArt: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(
                LinearGradient(
                    colors: [Color.purple.opacity(0.8), Color.blue.opacity(0.6)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(width: 280, height: 280)
            .overlay(
                Image(systemName: "music.note")
                    .foregroundColor(.white)
                    .font(.system(size: 80))
            )
            .shadow(color: Color.purple.opacity(0.3), radius: 20, x: 0, y: 10)
    }
    
    private var songInfo: some View {
        VStack(spacing: 8) {
            Text(playerViewModel.currentSong?.displayTitle ?? "No Song Playing")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
            
            Text(playerViewModel.currentSong?.displayArtist ?? "Unknown Artist")
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
        }
    }
    
    private var progressSection: some View {
        VStack(spacing: 8) {
            ProgressBar(progress: playerViewModel.progress)
                .frame(height: 4)
            
            HStack {
                Text(playerViewModel.formattedCurrentTime)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.gray)
                
                Spacer()
                
                Text(playerViewModel.formattedDuration)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.gray)
            }
        }
    }
    
    private var queueButton: some View {
        Button(action: playerViewModel.toggleQueue) {
            HStack(spacing: 8) {
                Image(systemName: "list.bullet")
                    .font(.system(size: 16, weight: .medium))
                
                Text("Queue")
                    .font(.system(size: 16, weight: .medium))
            }
            .foregroundColor(.white)
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white.opacity(0.1))
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.white.opacity(0.2), lineWidth: 1)
                    )
            )
        }
    }
}

#Preview {
    NowPlayingView()
        .environmentObject(PlayerViewModel())
} 