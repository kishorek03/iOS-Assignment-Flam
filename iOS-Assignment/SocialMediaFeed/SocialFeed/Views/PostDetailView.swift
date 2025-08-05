import SwiftUI

struct PostDetailView: View {
    let post: Post
    @EnvironmentObject var feedViewModel: FeedViewModel
    @StateObject private var postViewModel = PostViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Post Content
                    postContent
                    
                    // Comments Section
                    commentsSection
                }
                .padding(.horizontal, 16)
                .padding(.top, 16)
            }
            .background(Color.black)
            .navigationTitle("Post")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.white)
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { postViewModel.sharePost() }) {
                        Image(systemName: "square.and.arrow.up")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.white)
                    }
                }
            }
        }
        .onAppear {
            postViewModel.loadPost(id: post.id)
        }
    }
    
    private var postContent: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header
            postHeader
            
            // Content
            Text(post.content)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.white)
                .lineLimit(nil)
                .multilineTextAlignment(.leading)
            
            // Media
            if !post.mediaURLs.isEmpty {
                MediaView(mediaURLs: post.mediaURLs, mediaType: post.mediaType)
            }
            
            // Actions
            ActionBar(post: post)
                .environmentObject(feedViewModel)
            
            // Engagement Stats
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
            
            Divider()
                .background(Color.gray.opacity(0.3))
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
        }
    }
    
    private var commentsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Comments Header
            HStack {
                Text("Comments")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                
                Spacer()
                
                Text("\(postViewModel.comments.count)")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.gray)
            }
            
            // Add Comment
            addCommentSection
            
            // Comments List
            LazyVStack(spacing: 12) {
                ForEach(postViewModel.comments) { comment in
                    CommentView(comment: comment)
                        .environmentObject(postViewModel)
                }
            }
        }
    }
    
    private var addCommentSection: some View {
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
                .frame(width: 32, height: 32)
                .overlay(
                    Text("U")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                )
            
            // Comment Input
            HStack {
                TextField("Add a comment...", text: $postViewModel.newCommentText)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
                    .textFieldStyle(PlainTextFieldStyle())
                
                Button(action: {
                    postViewModel.addComment()
                }) {
                    Text("Post")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.blue)
                }
                .disabled(postViewModel.newCommentText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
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

struct CommentView: View {
    let comment: Comment
    @EnvironmentObject var postViewModel: PostViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Comment Header
            HStack(spacing: 8) {
                // Profile Image
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color.purple.opacity(0.7), Color.blue.opacity(0.5)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 28, height: 28)
                    .overlay(
                        Text(String(comment.author.displayName.prefix(1)))
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.white)
                    )
                
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 4) {
                        Text(comment.author.displayName)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.white)
                        
                        if comment.author.isVerified {
                            Image(systemName: "checkmark.seal.fill")
                                .font(.system(size: 10))
                                .foregroundColor(.blue)
                        }
                    }
                    
                    Text(comment.timeAgo)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.gray)
                }
                
                Spacer()
            }
            
            // Comment Content
            Text(comment.content)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.white)
                .lineLimit(nil)
                .multilineTextAlignment(.leading)
            
            // Comment Actions
            CommentActionBar(comment: comment)
                .environmentObject(postViewModel)
            
            // Replies
            if !comment.replies.isEmpty {
                VStack(spacing: 8) {
                    ForEach(comment.replies) { reply in
                        CommentView(comment: reply)
                            .environmentObject(postViewModel)
                            .padding(.leading, 20)
                    }
                }
            }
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
}

#Preview {
    PostDetailView(post: Post.samplePosts[0])
        .environmentObject(FeedViewModel())
} 