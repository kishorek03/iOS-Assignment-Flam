import SwiftUI

struct FeedView: View {
    @EnvironmentObject var feedViewModel: FeedViewModel
    @State private var selectedTab = 0
    
    var body: some View {
        VStack(spacing: 0) {
            // Tab Selector
            tabSelector
            
            // Feed Content
            TabView(selection: $selectedTab) {
                // For You Tab
                ForYouFeedView()
                    .tag(0)
                
                // Following Tab
                FollowingFeedView()
                    .tag(1)
                
                // Trending Tab
                TrendingFeedView()
                    .tag(2)
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
        }
        .background(Color.black)
        .alert("Error", isPresented: $feedViewModel.showError) {
            Button("OK") {}
        } message: {
            Text(feedViewModel.errorMessage ?? "An error occurred")
        }
    }
    
    private var tabSelector: some View {
        HStack(spacing: 0) {
            ForEach(["For You", "Following", "Trending"], id: \.self) { tab in
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        selectedTab = ["For You", "Following", "Trending"].firstIndex(of: tab) ?? 0
                    }
                }) {
                    VStack(spacing: 8) {
                        Text(tab)
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(selectedTab == ["For You", "Following", "Trending"].firstIndex(of: tab) ? .white : .gray)
                        
                        // Indicator
                        Rectangle()
                            .fill(selectedTab == ["For You", "Following", "Trending"].firstIndex(of: tab) ? Color.blue : Color.clear)
                            .frame(height: 2)
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 15)
        .background(Color.black)
    }
}

struct ForYouFeedView: View {
    @EnvironmentObject var feedViewModel: FeedViewModel
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(feedViewModel.posts) { post in
                    PostCardView(post: post)
                        .environmentObject(feedViewModel)
                }
                
                if feedViewModel.isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        .frame(maxWidth: .infinity)
                        .padding()
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)
        }
        .refreshable {
            feedViewModel.refreshFeed()
        }
        .onAppear {
            if feedViewModel.posts.isEmpty {
                feedViewModel.loadFeed()
            }
        }
    }
}

struct FollowingFeedView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "person.2.fill")
                .font(.system(size: 48))
                .foregroundColor(.gray)
            
            Text("Following Feed")
                .font(.system(size: 24, weight: .semibold))
                .foregroundColor(.white)
            
            Text("Follow some users to see their posts here")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
        }
        .padding(.top, 60)
    }
}

struct TrendingFeedView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "chart.line.uptrend.xyaxis")
                .font(.system(size: 48))
                .foregroundColor(.gray)
            
            Text("Trending")
                .font(.system(size: 24, weight: .semibold))
                .foregroundColor(.white)
            
            Text("Discover what's trending now")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
        }
        .padding(.top, 60)
    }
}

struct PostCardView: View {
    let post: Post
    @EnvironmentObject var feedViewModel: FeedViewModel
    @State private var showPostDetail = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header
            postHeader
            
            // Content
            postContent
            
            // Media
            if !post.mediaURLs.isEmpty {
                MediaView(mediaURLs: post.mediaURLs, mediaType: post.mediaType)
            }
            
            // Actions
            ActionBar(post: post)
                .environmentObject(feedViewModel)
            
            // Engagement Stats
            engagementStats
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.05))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
        )
        .onTapGesture {
            showPostDetail = true
        }
        .sheet(isPresented: $showPostDetail) {
            PostDetailView(post: post)
                .environmentObject(feedViewModel)
        }
    }
    
    private var postHeader: some View {
        HStack(spacing: 12) {
            // Profile Image
            Circle()
                .fill(
                    LinearGradient(
                        colors: [Color.purple.opacity(0.7), Color.blue.opacity(0.5)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 40, height: 40)
                .overlay(
                    Text(String(post.author.displayName.prefix(1)))
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                )
            
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 4) {
                    Text(post.author.displayName)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                    
                    if post.author.isVerified {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 12))
                            .foregroundColor(.blue)
                    }
                }
                
                HStack(spacing: 8) {
                    Text("@\(post.author.username)")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.gray)
                    
                    Text("•")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.gray)
                    
                    Text(post.timeAgo)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.gray)
                }
            }
            
            Spacer()
            
            Button(action: {}) {
                Image(systemName: "ellipsis")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.gray)
            }
        }
    }
    
    private var postContent: some View {
        Text(post.content)
            .font(.system(size: 16, weight: .medium))
            .foregroundColor(.white)
            .lineLimit(nil)
            .multilineTextAlignment(.leading)
    }
    
    private var engagementStats: some View {
        HStack(spacing: 16) {
            Text("\(post.formattedLikesCount) likes")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.gray)
            
            Text("\(post.formattedCommentsCount) comments")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.gray)
            
            Text("\(post.formattedSharesCount) shares")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.gray)
        }
    }
}

#Preview {
    FeedView()
        .environmentObject(FeedViewModel())
} 