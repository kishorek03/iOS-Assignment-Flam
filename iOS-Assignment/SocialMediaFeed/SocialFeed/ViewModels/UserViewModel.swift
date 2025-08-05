import Foundation
import Combine

class UserViewModel: ObservableObject {
    @Published var user: User?
    @Published var posts: [Post] = []
    @Published var followers: [User] = []
    @Published var following: [User] = []
    @Published var stats: UserStats?
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var showError = false
    @Published var isFollowing = false
    
    private let feedService = FeedService()
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Public Methods
    
    func loadUserProfile(id: String) {
        guard !isLoading else { return }
        
        isLoading = true
        errorMessage = nil
        
        feedService.fetchUserProfile(id: id)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.handleError(error)
                    }
                },
                receiveValue: { [weak self] response in
                    self?.user = response.user
                    self?.posts = response.posts
                    self?.followers = response.followers
                    self?.following = response.following
                    self?.stats = response.stats
                }
            )
            .store(in: &cancellables)
    }
    
    func followUser() {
        guard let user = user else { return }
        
        // This would be implemented with a follow endpoint
        isFollowing = true
        // Update followers count
        if let index = followers.firstIndex(where: { $0.id == "current_user" }) {
            // Add current user to followers
        }
    }
    
    func unfollowUser() {
        guard let user = user else { return }
        
        // This would be implemented with an unfollow endpoint
        isFollowing = false
        // Update followers count
        if let index = followers.firstIndex(where: { $0.id == "current_user" }) {
            // Remove current user from followers
        }
    }
    
    func shareProfile() {
        guard let user = user else { return }
        // Implement sharing functionality
        print("Sharing profile: \(user.username)")
    }
    
    func blockUser() {
        guard let user = user else { return }
        // Implement blocking functionality
        print("Blocking user: \(user.username)")
    }
    
    func reportUser() {
        guard let user = user else { return }
        // Implement reporting functionality
        print("Reporting user: \(user.username)")
    }
    
    // MARK: - Computed Properties
    
    var formattedTotalPosts: String {
        guard let stats = stats else { return "0" }
        if stats.totalPosts >= 1000 {
            return String(format: "%.1fK", Double(stats.totalPosts) / 1000.0)
        } else {
            return "\(stats.totalPosts)"
        }
    }
    
    var formattedTotalLikes: String {
        guard let stats = stats else { return "0" }
        if stats.totalLikes >= 1000000 {
            return String(format: "%.1fM", Double(stats.totalLikes) / 1000000.0)
        } else if stats.totalLikes >= 1000 {
            return String(format: "%.1fK", Double(stats.totalLikes) / 1000.0)
        } else {
            return "\(stats.totalLikes)"
        }
    }
    
    var formattedTotalViews: String {
        guard let stats = stats else { return "0" }
        if stats.totalViews >= 1000000 {
            return String(format: "%.1fM", Double(stats.totalViews) / 1000000.0)
        } else if stats.totalViews >= 1000 {
            return String(format: "%.1fK", Double(stats.totalViews) / 1000.0)
        } else {
            return "\(stats.totalViews)"
        }
    }
    
    var formattedEngagement: String {
        guard let stats = stats else { return "0%" }
        return String(format: "%.1f%%", stats.averageEngagement)
    }
    
    // MARK: - Private Methods
    
    private func handleError(_ error: APIError) {
        errorMessage = error.localizedDescription
        showError = true
    }
} 