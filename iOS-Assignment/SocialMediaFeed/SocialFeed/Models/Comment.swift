import Foundation

struct Comment: Identifiable, Codable, Equatable {
    let id: String
    let author: User
    let content: String
    let likesCount: Int
    let isLiked: Bool
    let createdAt: Date
    let replies: [Comment]
    
    var formattedLikesCount: String {
        if likesCount >= 1000 {
            return String(format: "%.1fK", Double(likesCount) / 1000.0)
        } else {
            return "\(likesCount)"
        }
    }
    
    var timeAgo: String {
        let timeInterval = Date().timeIntervalSince(createdAt)
        
        if timeInterval < 60 {
            return "now"
        } else if timeInterval < 3600 {
            let minutes = Int(timeInterval / 60)
            return "\(minutes)m"
        } else if timeInterval < 86400 {
            let hours = Int(timeInterval / 3600)
            return "\(hours)h"
        } else if timeInterval < 2592000 {
            let days = Int(timeInterval / 86400)
            return "\(days)d"
        } else {
            let months = Int(timeInterval / 2592000)
            return "\(months)mo"
        }
    }
    
    // Mock comments
    static let sampleComments: [Comment] = [
        Comment(
            id: "1",
            author: User.sampleUsers[1],
            content: "This looks amazing! Great work! 👏",
            likesCount: 12,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-1800),
            replies: []
        ),
        Comment(
            id: "2",
            author: User.sampleUsers[2],
            content: "I love the new SwiftUI features too! What's your favorite part?",
            likesCount: 8,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-3600),
            replies: [
                Comment(
                    id: "2.1",
                    author: User.sampleUsers[0],
                    content: "The new navigation APIs are incredible!",
                    likesCount: 3,
                    isLiked: false,
                    createdAt: Date().addingTimeInterval(-1800),
                    replies: []
                )
            ]
        ),
        Comment(
            id: "3",
            author: User.sampleUsers[3],
            content: "Can't wait to try this out! Thanks for sharing! 🚀",
            likesCount: 5,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-5400),
            replies: []
        )
    ]
} 