import Foundation

struct FeedResponse: Codable {
    let posts: [Post]
    let hasMore: Bool
    let nextCursor: String?
    let totalCount: Int
    
    static let empty = FeedResponse(
        posts: [],
        hasMore: false,
        nextCursor: nil,
        totalCount: 0
    )
}

struct PostDetailResponse: Codable {
    let post: Post
    let comments: [Comment]
    let relatedPosts: [Post]
}

struct UserProfileResponse: Codable {
    let user: User
    let posts: [Post]
    let followers: [User]
    let following: [User]
    let stats: UserStats
}

struct UserStats: Codable {
    let totalPosts: Int
    let totalLikes: Int
    let totalViews: Int
    let averageEngagement: Double
} 