import Foundation

struct Post: Identifiable, Codable, Equatable {
    let id: String
    let author: User
    let content: String
    let mediaURLs: [String]
    let mediaType: MediaType
    let likesCount: Int
    let commentsCount: Int
    let sharesCount: Int
    let isLiked: Bool
    let isBookmarked: Bool
    let createdAt: Date
    let location: String?
    let hashtags: [String]
    
    enum MediaType: String, Codable, CaseIterable {
        case none = "none"
        case image = "image"
        case video = "video"
        case gif = "gif"
    }
    
    var formattedLikesCount: String {
        if likesCount >= 1000000 {
            return String(format: "%.1fM", Double(likesCount) / 1000000.0)
        } else if likesCount >= 1000 {
            return String(format: "%.1fK", Double(likesCount) / 1000.0)
        } else {
            return "\(likesCount)"
        }
    }
    
    var formattedCommentsCount: String {
        if commentsCount >= 1000 {
            return String(format: "%.1fK", Double(commentsCount) / 1000.0)
        } else {
            return "\(commentsCount)"
        }
    }
    
    var formattedSharesCount: String {
        if sharesCount >= 1000 {
            return String(format: "%.1fK", Double(sharesCount) / 1000.0)
        } else {
            return "\(sharesCount)"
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
        } else if timeInterval < 31536000 {
            let months = Int(timeInterval / 2592000)
            return "\(months)mo"
        } else {
            let years = Int(timeInterval / 31536000)
            return "\(years)y"
        }
    }
    
    // Mock posts
    static let samplePosts: [Post] = [
        Post(
            id: "1",
            author: User.sampleUsers[0],
            content: "Just finished building an amazing iOS app! The new SwiftUI features are incredible. What's your favorite iOS development tip? 🤔 #iOS #SwiftUI #Development",
            mediaURLs: [],
            mediaType: .none,
            likesCount: 45,
            commentsCount: 12,
            sharesCount: 3,
            isLiked: false,
            isBookmarked: false,
            createdAt: Date().addingTimeInterval(-3600),
            location: "San Francisco, CA",
            hashtags: ["iOS", "SwiftUI", "Development"]
        ),
        Post(
            id: "2",
            author: User.sampleUsers[1],
            content: "Working on some new designs today. The creative process is always so fulfilling! 🎨✨",
            mediaURLs: ["design1.jpg", "design2.jpg"],
            mediaType: .image,
            likesCount: 234,
            commentsCount: 28,
            sharesCount: 15,
            isLiked: true,
            isBookmarked: true,
            createdAt: Date().addingTimeInterval(-7200),
            location: "New York, NY",
            hashtags: ["Design", "Creative", "Art"]
        ),
        Post(
            id: "3",
            author: User.sampleUsers[2],
            content: "The future of technology is here! Check out this amazing new gadget I just reviewed. The possibilities are endless! 📱💻 #Tech #Innovation #Review",
            mediaURLs: ["tech_video.mp4"],
            mediaType: .video,
            likesCount: 1200,
            commentsCount: 89,
            sharesCount: 156,
            isLiked: false,
            isBookmarked: false,
            createdAt: Date().addingTimeInterval(-10800),
            location: "Austin, TX",
            hashtags: ["Tech", "Innovation", "Review"]
        ),
        Post(
            id: "4",
            author: User.sampleUsers[3],
            content: "Just arrived in Tokyo! The cherry blossoms are absolutely breathtaking. This city never fails to amaze me! 🌸🇯🇵 #Travel #Tokyo #CherryBlossoms",
            mediaURLs: ["tokyo1.jpg", "tokyo2.jpg", "tokyo3.jpg"],
            mediaType: .image,
            likesCount: 890,
            commentsCount: 67,
            sharesCount: 34,
            isLiked: true,
            isBookmarked: false,
            createdAt: Date().addingTimeInterval(-14400),
            location: "Tokyo, Japan",
            hashtags: ["Travel", "Tokyo", "CherryBlossoms"]
        ),
        Post(
            id: "5",
            author: User.sampleUsers[4],
            content: "Today's special: Homemade pasta with truffle sauce! The secret is in the fresh ingredients and lots of love ❤️👨‍🍳 #Cooking #Pasta #Foodie",
            mediaURLs: ["pasta.jpg"],
            mediaType: .image,
            likesCount: 567,
            commentsCount: 45,
            sharesCount: 23,
            isLiked: false,
            isBookmarked: true,
            createdAt: Date().addingTimeInterval(-18000),
            location: "Paris, France",
            hashtags: ["Cooking", "Pasta", "Foodie"]
        )
    ]
} 