import Foundation
import Combine

class PostViewModel: ObservableObject {
    @Published var post: Post?
    @Published var comments: [Comment] = []
    @Published var relatedPosts: [Post] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var showError = false
    @Published var newCommentText = ""
    @Published var isAddingComment = false
    
    private let feedService = FeedService()
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Public Methods
    
    func loadPost(id: String) {
        guard !isLoading else { return }
        
        isLoading = true
        errorMessage = nil
        
        feedService.fetchPost(id: id)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.handleError(error)
                    }
                },
                receiveValue: { [weak self] response in
                    self?.post = response.post
                    self?.comments = response.comments
                    self?.relatedPosts = response.relatedPosts
                }
            )
            .store(in: &cancellables)
    }
    
    func likePost() {
        guard let post = post else { return }
        
        feedService.likePost(post.id)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    if case .failure(let error) = completion {
                        self?.handleError(error)
                    }
                },
                receiveValue: { [weak self] _ in
                    self?.updatePostLikeStatus(isLiked: !post.isLiked)
                }
            )
            .store(in: &cancellables)
    }
    
    func bookmarkPost() {
        guard let post = post else { return }
        
        feedService.bookmarkPost(post.id)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    if case .failure(let error) = completion {
                        self?.handleError(error)
                    }
                },
                receiveValue: { [weak self] _ in
                    self?.updatePostBookmarkStatus(isBookmarked: !post.isBookmarked)
                }
            )
            .store(in: &cancellables)
    }
    
    func sharePost() {
        guard let post = post else { return }
        // Implement sharing functionality
        print("Sharing post: \(post.id)")
    }
    
    func addComment() {
        guard let post = post, !newCommentText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        
        isAddingComment = true
        
        feedService.addComment(postId: post.id, content: newCommentText)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isAddingComment = false
                    if case .failure(let error) = completion {
                        self?.handleError(error)
                    }
                },
                receiveValue: { [weak self] comment in
                    self?.comments.insert(comment, at: 0)
                    self?.newCommentText = ""
                    self?.updatePostCommentCount(increment: 1)
                }
            )
            .store(in: &cancellables)
    }
    
    func likeComment(_ comment: Comment) {
        let endpoint: APIEndpoint = comment.isLiked ? .unlikeComment(id: comment.id) : .likeComment(id: comment.id)
        
        feedService.likeComment(comment.id)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    if case .failure(let error) = completion {
                        self?.handleError(error)
                    }
                },
                receiveValue: { [weak self] _ in
                    self?.updateCommentLikeStatus(comment.id, isLiked: !comment.isLiked)
                }
            )
            .store(in: &cancellables)
    }
    
    // MARK: - Private Methods
    
    private func handleError(_ error: APIError) {
        errorMessage = error.localizedDescription
        showError = true
    }
    
    private func updatePostLikeStatus(isLiked: Bool) {
        guard var updatedPost = post else { return }
        updatedPost = Post(
            id: updatedPost.id,
            author: updatedPost.author,
            content: updatedPost.content,
            mediaURLs: updatedPost.mediaURLs,
            mediaType: updatedPost.mediaType,
            likesCount: isLiked ? updatedPost.likesCount + 1 : updatedPost.likesCount - 1,
            commentsCount: updatedPost.commentsCount,
            sharesCount: updatedPost.sharesCount,
            isLiked: isLiked,
            isBookmarked: updatedPost.isBookmarked,
            createdAt: updatedPost.createdAt,
            location: updatedPost.location,
            hashtags: updatedPost.hashtags
        )
        post = updatedPost
    }
    
    private func updatePostBookmarkStatus(isBookmarked: Bool) {
        guard var updatedPost = post else { return }
        updatedPost = Post(
            id: updatedPost.id,
            author: updatedPost.author,
            content: updatedPost.content,
            mediaURLs: updatedPost.mediaURLs,
            mediaType: updatedPost.mediaType,
            likesCount: updatedPost.likesCount,
            commentsCount: updatedPost.commentsCount,
            sharesCount: updatedPost.sharesCount,
            isLiked: updatedPost.isLiked,
            isBookmarked: isBookmarked,
            createdAt: updatedPost.createdAt,
            location: updatedPost.location,
            hashtags: updatedPost.hashtags
        )
        post = updatedPost
    }
    
    private func updatePostCommentCount(increment: Int) {
        guard var updatedPost = post else { return }
        updatedPost = Post(
            id: updatedPost.id,
            author: updatedPost.author,
            content: updatedPost.content,
            mediaURLs: updatedPost.mediaURLs,
            mediaType: updatedPost.mediaType,
            likesCount: updatedPost.likesCount,
            commentsCount: updatedPost.commentsCount + increment,
            sharesCount: updatedPost.sharesCount,
            isLiked: updatedPost.isLiked,
            isBookmarked: updatedPost.isBookmarked,
            createdAt: updatedPost.createdAt,
            location: updatedPost.location,
            hashtags: updatedPost.hashtags
        )
        post = updatedPost
    }
    
    private func updateCommentLikeStatus(_ commentId: String, isLiked: Bool) {
        if let index = comments.firstIndex(where: { $0.id == commentId }) {
            var updatedComment = comments[index]
            updatedComment = Comment(
                id: updatedComment.id,
                author: updatedComment.author,
                content: updatedComment.content,
                likesCount: isLiked ? updatedComment.likesCount + 1 : updatedComment.likesCount - 1,
                isLiked: isLiked,
                createdAt: updatedComment.createdAt,
                replies: updatedComment.replies
            )
            comments[index] = updatedComment
        }
    }
} 