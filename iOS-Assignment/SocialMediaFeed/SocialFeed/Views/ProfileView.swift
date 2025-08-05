import SwiftUI

struct ProfileView: View {
    @StateObject private var userViewModel = UserViewModel()
    let userId: String
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Profile Header
                profileHeader
                
                // Stats
                statsSection
                
                // Bio
                if let user = userViewModel.user, let bio = user.bio {
                    bioSection(bio)
                }
                
                // Posts Grid
                postsGrid
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)
        }
        .background(Color.black)
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            userViewModel.loadUserProfile(id: userId)
        }
    }
    
    private var profileHeader: some View {
        VStack(spacing: 16) {
            // Profile Image
            Circle()
                .fill(
                    LinearGradient(
                        colors: [Color.purple.opacity(0.7), Color.blue.opacity(0.5)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 100, height: 100)
                .overlay(
                    Text(String(userViewModel.user?.displayName.prefix(1) ?? "U"))
                        .font(.system(size: 40, weight: .semibold))
                        .foregroundColor(.white)
                )
            
            // User Info
            VStack(spacing: 8) {
                HStack(spacing: 8) {
                    Text(userViewModel.user?.displayName ?? "User")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                    
                    if userViewModel.user?.isVerified == true {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 20))
                            .foregroundColor(.blue)
                    }
                }
                
                Text("@\(userViewModel.user?.username ?? "username")")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.gray)
            }
            
            // Action Buttons
            HStack(spacing: 12) {
                Button(action: {
                    if userViewModel.isFollowing {
                        userViewModel.unfollowUser()
                    } else {
                        userViewModel.followUser()
                    }
                }) {
                    Text(userViewModel.isFollowing ? "Following" : "Follow")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(userViewModel.isFollowing ? .white : .black)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 8)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(userViewModel.isFollowing ? Color.gray.opacity(0.3) : Color.blue)
                        )
                }
                
                Button(action: { userViewModel.shareProfile() }) {
                    Text("Share")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 8)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.white.opacity(0.3), lineWidth: 1)
                        )
                }
            }
        }
    }
    
    private var statsSection: some View {
        HStack(spacing: 40) {
            VStack(spacing: 4) {
                Text(userViewModel.user?.formattedFollowersCount ?? "0")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.white)
                
                Text("Followers")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.gray)
            }
            
            VStack(spacing: 4) {
                Text("\(userViewModel.user?.followingCount ?? 0)")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.white)
                
                Text("Following")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.gray)
            }
            
            VStack(spacing: 4) {
                Text(userViewModel.formattedTotalPosts)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.white)
                
                Text("Posts")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.gray)
            }
        }
        .padding(.vertical, 16)
    }
    
    private func bioSection(_ bio: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Bio")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
            
            Text(bio)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.white)
                .lineLimit(nil)
                .multilineTextAlignment(.leading)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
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
    
    private var postsGrid: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 4), count: 3), spacing: 4) {
            ForEach(userViewModel.posts) { post in
                PostThumbnailView(post: post)
            }
        }
    }
}

struct PostThumbnailView: View {
    let post: Post
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(
                    LinearGradient(
                        colors: [Color.purple.opacity(0.6), Color.blue.opacity(0.4)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .aspectRatio(1, contentMode: .fit)
            
            if post.mediaType == .video {
                Image(systemName: "play.circle.fill")
                    .font(.system(size: 24))
                    .foregroundColor(.white)
            }
        }
    }
}

#Preview {
    NavigationView {
        ProfileView(userId: "1")
    }
} 