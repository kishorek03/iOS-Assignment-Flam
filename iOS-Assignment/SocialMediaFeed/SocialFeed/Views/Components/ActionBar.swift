import SwiftUI

struct ActionBar: View {
    let post: Post
    @EnvironmentObject var feedViewModel: FeedViewModel
    
    var body: some View {
        HStack(spacing: 20) {
            // Like Button
            Button(action: {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    feedViewModel.likePost(post)
                }
            }) {
                HStack(spacing: 6) {
                    Image(systemName: post.isLiked ? "heart.fill" : "heart")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(post.isLiked ? .red : .gray)
                        .scaleEffect(post.isLiked ? 1.2 : 1.0)
                        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: post.isLiked)
                    
                    Text(post.formattedLikesCount)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.gray)
                }
            }
            
            // Comment Button
            Button(action: {
                // Navigate to post detail for commenting
            }) {
                HStack(spacing: 6) {
                    Image(systemName: "bubble.left")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(.gray)
                    
                    Text(post.formattedCommentsCount)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.gray)
                }
            }
            
            // Share Button
            Button(action: {
                feedViewModel.sharePost(post)
            }) {
                HStack(spacing: 6) {
                    Image(systemName: "square.and.arrow.up")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(.gray)
                    
                    Text(post.formattedSharesCount)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.gray)
                }
            }
            
            Spacer()
            
            // Bookmark Button
            Button(action: {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    feedViewModel.bookmarkPost(post)
                }
            }) {
                Image(systemName: post.isBookmarked ? "bookmark.fill" : "bookmark")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(post.isBookmarked ? .blue : .gray)
                    .scaleEffect(post.isBookmarked ? 1.1 : 1.0)
                    .animation(.spring(response: 0.3, dampingFraction: 0.6), value: post.isBookmarked)
            }
        }
        .padding(.top, 8)
    }
}

struct CommentActionBar: View {
    let comment: Comment
    @EnvironmentObject var postViewModel: PostViewModel
    
    var body: some View {
        HStack(spacing: 16) {
            // Like Button
            Button(action: {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    postViewModel.likeComment(comment)
                }
            }) {
                HStack(spacing: 4) {
                    Image(systemName: comment.isLiked ? "heart.fill" : "heart")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(comment.isLiked ? .red : .gray)
                        .scaleEffect(comment.isLiked ? 1.2 : 1.0)
                        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: comment.isLiked)
                    
                    Text(comment.formattedLikesCount)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.gray)
                }
            }
            
            // Reply Button
            Button(action: {
                // Implement reply functionality
            }) {
                Text("Reply")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.gray)
            }
            
            // Time
            Text(comment.timeAgo)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.gray)
            
            Spacer()
        }
        .padding(.top, 4)
    }
}

#Preview {
    VStack(spacing: 20) {
        ActionBar(post: Post.samplePosts[0])
            .environmentObject(FeedViewModel())
        
        CommentActionBar(comment: Comment.sampleComments[0])
            .environmentObject(PostViewModel())
    }
    .padding()
    .background(Color.black)
} 