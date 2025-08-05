import Foundation
import Combine

class MockAPIClient: APIClient {
    override func request<T: Codable>(_ endpoint: APIEndpoint) -> AnyPublisher<T, APIError> {
        // Simulate network delay
        return Future<T, APIError> { promise in
            DispatchQueue.main.asyncAfter(deadline: .now() + Double.random(in: 0.5...1.5)) {
                switch endpoint {
                case .feed:
                    if let response = FeedResponse(
                        posts: Post.samplePosts,
                        hasMore: true,
                        nextCursor: "next_cursor_123",
                        totalCount: Post.samplePosts.count
                    ) as? T {
                        promise(.success(response))
                    } else {
                        promise(.failure(.decodingError(NSError())))
                    }
                    
                case .post(let id):
                    if let post = Post.samplePosts.first(where: { $0.id == id }) {
                        let response = PostDetailResponse(
                            post: post,
                            comments: Comment.sampleComments,
                            relatedPosts: Array(Post.samplePosts.prefix(3))
                        )
                        if let typedResponse = response as? T {
                            promise(.success(typedResponse))
                        } else {
                            promise(.failure(.decodingError(NSError())))
                        }
                    } else {
                        promise(.failure(.serverError(404)))
                    }
                    
                case .userProfile(let id):
                    if let user = User.sampleUsers.first(where: { $0.id == id }) {
                        let response = UserProfileResponse(
                            user: user,
                            posts: Post.samplePosts.filter { $0.author.id == id },
                            followers: Array(User.sampleUsers.prefix(3)),
                            following: Array(User.sampleUsers.suffix(2)),
                            stats: UserStats(
                                totalPosts: 25,
                                totalLikes: 1500,
                                totalViews: 50000,
                                averageEngagement: 4.2
                            )
                        )
                        if let typedResponse = response as? T {
                            promise(.success(typedResponse))
                        } else {
                            promise(.failure(.decodingError(NSError())))
                        }
                    } else {
                        promise(.failure(.serverError(404)))
                    }
                    
                case .likePost, .unlikePost, .bookmarkPost, .unbookmarkPost,
                     .likeComment, .unlikeComment:
                    if let response = EmptyResponse() as? T {
                        promise(.success(response))
                    } else {
                        promise(.failure(.decodingError(NSError())))
                    }
                    
                case .comment:
                    let newComment = Comment(
                        id: UUID().uuidString,
                        author: User.sampleUsers[0],
                        content: "Mock comment",
                        likesCount: 0,
                        isLiked: false,
                        createdAt: Date(),
                        replies: []
                    )
                    if let response = newComment as? T {
                        promise(.success(response))
                    } else {
                        promise(.failure(.decodingError(NSError())))
                    }
                    
                default:
                    promise(.failure(.unknown))
                }
            }
        }
        .eraseToAnyPublisher()
    }
}

struct EmptyResponse: Codable {} 