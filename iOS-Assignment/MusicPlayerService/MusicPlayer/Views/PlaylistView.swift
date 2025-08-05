import SwiftUI

struct PlaylistView: View {
    @EnvironmentObject var playerViewModel: PlayerViewModel
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(playerViewModel.playlists) { playlist in
                    PlaylistCardView(playlist: playlist) {
                        playerViewModel.playPlaylist(playlist)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
        }
    }
}

struct PlaylistCardView: View {
    let playlist: Playlist
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 12) {
                // Header
                HStack {
                    // Playlist Icon
                    RoundedRectangle(cornerRadius: 12)
                        .fill(
                            LinearGradient(
                                colors: [Color.purple.opacity(0.7), Color.blue.opacity(0.5)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 60, height: 60)
                        .overlay(
                            Image(systemName: "music.note.list")
                                .foregroundColor(.white)
                                .font(.system(size: 24))
                        )
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(playlist.name)
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                            .lineLimit(1)
                        
                        if let description = playlist.description {
                            Text(description)
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(.gray)
                                .lineLimit(2)
                        }
                        
                        HStack(spacing: 16) {
                            Text("\(playlist.songs.count) songs")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.gray)
                            
                            Text(playlist.formattedTotalDuration)
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.gray)
                        }
                    }
                    
                    Spacer()
                    
                    Image(systemName: "play.circle.fill")
                        .font(.system(size: 32))
                        .foregroundColor(.purple)
                }
                
                // Song Preview
                if !playlist.songs.isEmpty {
                    VStack(spacing: 8) {
                        ForEach(Array(playlist.songs.prefix(3))) { song in
                            HStack(spacing: 12) {
                                Circle()
                                    .fill(Color.gray.opacity(0.3))
                                    .frame(width: 4, height: 4)
                                
                                Text(song.displayTitle)
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(.gray)
                                    .lineLimit(1)
                                
                                Spacer()
                                
                                Text(song.formattedDuration)
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundColor(.gray.opacity(0.7))
                            }
                        }
                        
                        if playlist.songs.count > 3 {
                            HStack {
                                Circle()
                                    .fill(Color.gray.opacity(0.3))
                                    .frame(width: 4, height: 4)
                                
                                Text("+ \(playlist.songs.count - 3) more songs")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(.gray)
                                
                                Spacer()
                            }
                        }
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.white.opacity(0.05))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.white.opacity(0.1), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct QueueView: View {
    @EnvironmentObject var playerViewModel: PlayerViewModel
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                if playerViewModel.currentQueue.isEmpty {
                    emptyQueueView
                } else {
                    ForEach(Array(playerViewModel.currentQueue.enumerated()), id: \.element.id) { index, song in
                        QueueSongRowView(
                            song: song,
                            isCurrentSong: index == playerViewModel.currentIndex,
                            onTap: {
                                playerViewModel.selectSong(song)
                            }
                        )
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
        }
    }
    
    private var emptyQueueView: some View {
        VStack(spacing: 16) {
            Image(systemName: "music.note.list")
                .font(.system(size: 48))
                .foregroundColor(.gray)
            
            Text("Queue is Empty")
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.white)
            
            Text("Add songs to your queue to start listening")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
        }
        .padding(.top, 60)
    }
}

struct QueueSongRowView: View {
    let song: Song
    let isCurrentSong: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 15) {
                // Current Song Indicator
                if isCurrentSong {
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.purple)
                        .frame(width: 4, height: 40)
                } else {
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.clear)
                        .frame(width: 4, height: 40)
                }
                
                // Album Art
                RoundedRectangle(cornerRadius: 8)
                    .fill(
                        LinearGradient(
                            colors: isCurrentSong ? 
                                [Color.purple.opacity(0.8), Color.blue.opacity(0.6)] :
                                [Color.purple.opacity(0.4), Color.blue.opacity(0.3)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 50, height: 50)
                    .overlay(
                        Image(systemName: "music.note")
                            .foregroundColor(.white)
                            .font(.system(size: 20))
                    )
                
                // Song Info
                VStack(alignment: .leading, spacing: 4) {
                    Text(song.displayTitle)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(isCurrentSong ? .white : .white.opacity(0.8))
                        .lineLimit(1)
                    
                    Text(song.displayArtist)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(isCurrentSong ? .purple : .gray)
                        .lineLimit(1)
                }
                
                Spacer()
                
                // Duration
                Text(song.formattedDuration)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.gray)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isCurrentSong ? Color.purple.opacity(0.1) : Color.white.opacity(0.05))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(isCurrentSong ? Color.purple.opacity(0.3) : Color.white.opacity(0.1), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    PlaylistView()
        .environmentObject(PlayerViewModel())
} 