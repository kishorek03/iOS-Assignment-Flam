import SwiftUI

struct ContentView: View {
    @StateObject private var feedViewModel = FeedViewModel()
    
    var body: some View {
        NavigationView {
            FeedView()
                .environmentObject(feedViewModel)
                .navigationTitle("Social Feed")
                .navigationBarTitleDisplayMode(.large)
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
} 