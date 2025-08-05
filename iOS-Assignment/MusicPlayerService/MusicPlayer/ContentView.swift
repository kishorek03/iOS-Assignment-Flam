import SwiftUI

struct ContentView: View {
    @StateObject private var playerViewModel = PlayerViewModel()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Main player view
                PlayerView()
                    .environmentObject(playerViewModel)
                
                // Now playing view
                NowPlayingView()
                    .environmentObject(playerViewModel)
            }
            .background(
                LinearGradient(
                    colors: [Color.black.opacity(0.8), Color.purple.opacity(0.6)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .navigationTitle("Music Player")
            .navigationBarTitleDisplayMode(.inline)
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
} 