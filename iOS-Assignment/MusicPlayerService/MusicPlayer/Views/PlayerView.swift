import SwiftUI

struct PlayerView: View {
    @EnvironmentObject var playerViewModel: PlayerViewModel
    @State private var selectedTab = 0
    
    var body: some View {
        VStack(spacing: 0) {
            // Source Type Selector
            sourceTypeSelector
            
            // Tab Content
            TabView(selection: $selectedTab) {
                // Library Tab
                LibraryView()
                    .tag(0)
                
                // Playlists Tab
                PlaylistView()
                    .tag(1)
                
                // TheAudioDB Tab
                TheAudioDBView(playerViewModel: playerViewModel)
                    .tag(2)
                
                // Queue Tab
                QueueView()
                    .tag(3)
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
        }
        .background(
            LinearGradient(
                colors: [
                    Color.black.opacity(0.9),
                    Color.purple.opacity(0.7),
                    Color.blue.opacity(0.5)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
    }
    
    private var sourceTypeSelector: some View {
        HStack(spacing: 20) {
            ForEach(SourceType.allCases) { sourceType in
                SourceTypeButton(
                    sourceType: sourceType,
                    isSelected: playerViewModel.selectedSourceType == sourceType
                ) {
                    playerViewModel.switchSourceType(sourceType)
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 15)
    }
}

struct SourceTypeButton: View {
    let sourceType: SourceType
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: sourceType.icon)
                    .font(.system(size: 16, weight: .medium))
                
                Text(sourceType.rawValue)
                    .font(.system(size: 14, weight: .medium))
            }
            .foregroundColor(isSelected ? .white : .gray)
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(
                        isSelected ?
                        LinearGradient(
                            colors: [Color.purple.opacity(0.8), Color.blue.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ) :
                        Color.white.opacity(0.1)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.white.opacity(0.2), lineWidth: 1)
                    )
            )
        }
        .scaleEffect(isSelected ? 1.05 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: isSelected)
    }
}

struct LibraryView: View {
    @EnvironmentObject var playerViewModel: PlayerViewModel
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(Song.sampleSongs) { song in
                    SongRowView(song: song) {
                        playerViewModel.selectSong(song)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
        }
    }
}

struct SongRowView: View {
    let song: Song
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 15) {
                // Album Art Placeholder
                RoundedRectangle(cornerRadius: 8)
                    .fill(
                        LinearGradient(
                            colors: [Color.purple.opacity(0.6), Color.blue.opacity(0.4)],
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
                        .foregroundColor(.white)
                        .lineLimit(1)
                    
                    Text(song.displayArtist)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.gray)
                        .lineLimit(1)
                }
                
                Spacer()
                
                // Duration
                Text(song.formattedDuration)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.gray)
                
                // Source Type Indicator
                Circle()
                    .fill(Color(song.sourceType.color))
                    .frame(width: 8, height: 8)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.05))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.white.opacity(0.1), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    PlayerView()
        .environmentObject(PlayerViewModel())
} 