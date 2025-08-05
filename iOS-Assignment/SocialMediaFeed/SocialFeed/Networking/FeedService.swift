import Foundation
import Combine

class FeedService: ObservableObject {
    private let apiClient = APIClient.shared
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Feed Methods
    
    func fetchFeed(cursor: String? = nil) -> AnyPublisher<FeedResponse, APIError> {
        return apiClient.request(.feed(cursor: cursor))
    }
    
    func fetchPost(id: String) -> AnyPublisher<PostDetailResponse, APIError> {
        return apiClient.request(.post(id: id))
    }
    
    func fetchUserProfile(id: String) -> AnyPublisher<UserProfileResponse, APIError> {
        return apiClient.request(.userProfile(id: id))
    }
    
    // MARK: - Post Actions
    
    func likePost(id: String) -> AnyPublisher<Void, APIError> {
        return apiClient.request(.likePost(id: id))
            .map { _ in () }
            .eraseToAnyPublisher()
    }
    
    func unlikePost(id: String) -> AnyPublisher<Void, APIError> {
        return apiClient.request(.unlikePost(id: id))
            .map { _ in () }
            .eraseToAnyPublisher()
    }
    
    func bookmarkPost(id: String) -> AnyPublisher<Void, APIError> {
        return apiClient.request(.bookmarkPost(id: id))
            .map { _ in () }
            .eraseToAnyPublisher()
    }
    
    func unbookmarkPost(id: String) -> AnyPublisher<Void, APIError> {
        return apiClient.request(.unbookmarkPost(id: id))
            .map { _ in () }
            .eraseToAnyPublisher()
    }
    
    // MARK: - Comment Methods
    
    func addComment(postId: String, content: String) -> AnyPublisher<Comment, APIError> {
        return apiClient.request(.comment(postId: postId, content: content))
    }
    
    func likeComment(id: String) -> AnyPublisher<Void, APIError> {
        return apiClient.request(.likeComment(id: id))
            .map { _ in () }
            .eraseToAnyPublisher()
    }
    
    func unlikeComment(id: String) -> AnyPublisher<Void, APIError> {
        return apiClient.request(.unlikeComment(id: id))
            .map { _ in () }
            .eraseToAnyPublisher()
    }
    
    // MARK: - Search Methods
    
    func searchPosts(query: String) -> AnyPublisher<FeedResponse, APIError> {
        // This would be implemented with a search endpoint
        return Just(FeedResponse.empty)
            .setFailureType(to: APIError.self)
            .eraseToAnyPublisher()
    }
    
    func searchUsers(query: String) -> AnyPublisher<[User], APIError> {
        // This would be implemented with a search endpoint
        return Just([])
            .setFailureType(to: APIError.self)
            .eraseToAnyPublisher()
    }
    
    // MARK: - Trending Methods
    
    func fetchTrendingPosts() -> AnyPublisher<FeedResponse, APIError> {
        // This would be implemented with a trending endpoint
        return Just(FeedResponse.empty)
            .setFailureType(to: APIError.self)
            .eraseToAnyPublisher()
    }
    
    func fetchTrendingHashtags() -> AnyPublisher<[String], APIError> {
        // This would be implemented with a trending hashtags endpoint
        return Just([])
            .setFailureType(to: APIError.self)
            .eraseToAnyPublisher()
    }
} 