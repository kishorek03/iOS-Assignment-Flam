import Foundation
import Combine

class FeedViewModel: ObservableObject {
    @Published var posts: [Post] = []
    @Published var isLoading = false
    @Published var isRefreshing = false
    @Published var hasMoreContent = true
    @Published var errorMessage: String?
    @Published var showError = false
    
    private let feedService = FeedService()
    private var cancellables = Set<AnyCancellable>()
    private var currentCursor: String?
    
    init() {
        loadFeed()
    }
    
    // MARK: - Public Methods
    
    func loadFeed() {
        guard !isLoading else { return }
        
        isLoading = true
        errorMessage = nil
        
        feedService.fetchFeed(cursor: currentCursor)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.handleError(error)
                    }
                },
                receiveValue: { [weak self] response in
                    self?.handleFeedResponse(response)
                }
            )
            .store(in: &cancellables)
    }
    
    func refreshFeed() {
        guard !isRefreshing else { return }
        
        isRefreshing = true
        currentCursor = nil
        
        feedService.fetchFeed(cursor: nil)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isRefreshing = false
                    if case .failure(let error) = completion {
                        self?.handleError(error)
                    }
                },
                receiveValue: { [weak self] response in
                    self?.posts = response.posts
                    self?.currentCursor = response.nextCursor
                    self?.hasMoreContent = response.hasMore
                }
            )
            .store(in: &cancellables)
    }
    
    func loadMoreContent() {
        guard hasMoreContent && !isLoading else { return }
        loadFeed()
    }
    
    func likePost(_ post: Post) {
        let endpoint: APIEndpoint = post.isLiked ? .unlikePost(id: post.id) : .likePost(id: post.id)
        
        feedService.likePost(post.id)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    if case .failure(let error) = completion {
                        self?.handleError(error)
                    }
                },
                receiveValue: { [weak self] _ in
                    self?.updatePostLikeStatus(post.id, isLiked: !post.isLiked)
                }
            )
            .store(in: &cancellables)
    }
    
    func bookmarkPost(_ post: Post) {
        let endpoint: APIEndpoint = post.isBookmarked ? .unbookmarkPost(id: post.id) : .bookmarkPost(id: post.id)
        
        feedService.bookmarkPost(post.id)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    if case .failure(let error) = completion {
                        self?.handleError(error)
                    }
                },
                receiveValue: { [weak self] _ in
                    self?.updatePostBookmarkStatus(post.id, isBookmarked: !post.isBookmarked)
                }
            )
            .store(in: &cancellables)
    }
    
    func sharePost(_ post: Post) {
        // Implement sharing functionality
        print("Sharing post: \(post.id)")
    }
    
    func addComment(to post: Post, content: String) {
        feedService.addComment(postId: post.id, content: content)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    if case .failure(let error) = completion {
                        self?.handleError(error)
                    }
                },
                receiveValue: { [weak self] comment in
                    self?.updatePostCommentCount(post.id, increment: 1)
                }
            )
            .store(in: &cancellables)
    }
    
    // MARK: - Private Methods
    
    private func handleFeedResponse(_ response: FeedResponse) {
        if currentCursor == nil {
            // First load
            posts = response.posts
        } else {
            // Load more
            posts.append(contentsOf: response.posts)
        }
        
        currentCursor = response.nextCursor
        hasMoreContent = response.hasMore
    }
    
    private func handleError(_ error: APIError) {
        errorMessage = error.localizedDescription
        showError = true
    }
    
    private func updatePostLikeStatus(_ postId: String, isLiked: Bool) {
        if let index = posts.firstIndex(where: { $0.id == postId }) {
            var updatedPost = posts[index]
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
            posts[index] = updatedPost
        }
    }
    
    private func updatePostBookmarkStatus(_ postId: String, isBookmarked: Bool) {
        if let index = posts.firstIndex(where: { $0.id == postId }) {
            var updatedPost = posts[index]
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
            posts[index] = updatedPost
        }
    }
    
    private func updatePostCommentCount(_ postId: String, increment: Int) {
        if let index = posts.firstIndex(where: { $0.id == postId }) {
            var updatedPost = posts[index]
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
            posts[index] = updatedPost
        }
    }
} 