import SwiftUI

struct PlayerControls: View {
    @EnvironmentObject var playerViewModel: PlayerViewModel
    
    var body: some View {
        VStack(spacing: 30) {
            // Main Controls
            HStack(spacing: 40) {
                // Shuffle Button
                Button(action: playerViewModel.toggleShuffle) {
                    Image(systemName: "shuffle")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(playerViewModel.shuffleMode ? .purple : .white)
                }
                
                // Previous Button
                Button(action: playerViewModel.playPrevious) {
                    Image(systemName: "backward.fill")
                        .font(.system(size: 24, weight: .medium))
                        .foregroundColor(.white)
                }
                .disabled(!playerViewModel.canPlayPrevious)
                .opacity(playerViewModel.canPlayPrevious ? 1.0 : 0.5)
                
                // Play/Pause Button
                Button(action: {
                    if playerViewModel.isPlaying {
                        playerViewModel.pause()
                    } else {
                        playerViewModel.play()
                    }
                }) {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [Color.purple.opacity(0.8), Color.blue.opacity(0.6)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 70, height: 70)
                            .shadow(color: Color.purple.opacity(0.3), radius: 10, x: 0, y: 5)
                        
                        Image(systemName: playerViewModel.isPlaying ? "pause.fill" : "play.fill")
                            .font(.system(size: 28, weight: .medium))
                            .foregroundColor(.white)
                    }
                }
                .scaleEffect(playerViewModel.isPlaying ? 1.0 : 1.0)
                .animation(.easeInOut(duration: 0.2), value: playerViewModel.isPlaying)
                
                // Next Button
                Button(action: playerViewModel.playNext) {
                    Image(systemName: "forward.fill")
                        .font(.system(size: 24, weight: .medium))
                        .foregroundColor(.white)
                }
                .disabled(!playerViewModel.canPlayNext)
                .opacity(playerViewModel.canPlayNext ? 1.0 : 0.5)
                
                // Repeat Button
                Button(action: playerViewModel.cycleRepeatMode) {
                    Image(systemName: playerViewModel.repeatMode.icon)
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(playerViewModel.repeatMode != .none ? .purple : .white)
                }
            }
            
            // Volume Control
            volumeControl
        }
    }
    
    private var volumeControl: some View {
        HStack(spacing: 15) {
            Image(systemName: "speaker.fill")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.gray)
            
            Slider(
                value: Binding(
                    get: { playerViewModel.volume },
                    set: { playerViewModel.setVolume($0) }
                ),
                in: 0...1,
                step: 0.01
            ) {
                Text("Volume")
            } minimumValueLabel: {
                Image(systemName: "speaker.wave.1.fill")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            } maximumValueLabel: {
                Image(systemName: "speaker.wave.3.fill")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
            .accentColor(.purple)
            
            Image(systemName: "speaker.wave.3.fill")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.gray)
        }
        .padding(.horizontal, 20)
    }
}

struct MiniPlayerControls: View {
    @EnvironmentObject var playerViewModel: PlayerViewModel
    
    var body: some View {
        HStack(spacing: 20) {
            // Previous Button
            Button(action: playerViewModel.playPrevious) {
                Image(systemName: "backward.fill")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
            }
            .disabled(!playerViewModel.canPlayPrevious)
            .opacity(playerViewModel.canPlayPrevious ? 1.0 : 0.5)
            
            // Play/Pause Button
            Button(action: {
                if playerViewModel.isPlaying {
                    playerViewModel.pause()
                } else {
                    playerViewModel.play()
                }
            }) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [Color.purple.opacity(0.8), Color.blue.opacity(0.6)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 50, height: 50)
                        .shadow(color: Color.purple.opacity(0.3), radius: 5, x: 0, y: 2)
                    
                    Image(systemName: playerViewModel.isPlaying ? "pause.fill" : "play.fill")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(.white)
                }
            }
            .scaleEffect(playerViewModel.isPlaying ? 1.0 : 1.0)
            .animation(.easeInOut(duration: 0.2), value: playerViewModel.isPlaying)
            
            // Next Button
            Button(action: playerViewModel.playNext) {
                Image(systemName: "forward.fill")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
            }
            .disabled(!playerViewModel.canPlayNext)
            .opacity(playerViewModel.canPlayNext ? 1.0 : 0.5)
        }
    }
}

struct ControlButton: View {
    let icon: String
    let isActive: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 20, weight: .medium))
                .foregroundColor(isActive ? .purple : .white)
                .frame(width: 44, height: 44)
                .background(
                    Circle()
                        .fill(isActive ? Color.purple.opacity(0.2) : Color.clear)
                )
        }
    }
}

#Preview {
    VStack(spacing: 40) {
        PlayerControls()
            .environmentObject(PlayerViewModel())
        
        MiniPlayerControls()
            .environmentObject(PlayerViewModel())
    }
    .padding()
    .background(Color.black)
} 