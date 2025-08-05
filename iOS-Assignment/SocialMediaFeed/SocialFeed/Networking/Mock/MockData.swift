import Foundation

extension Post {
    static let mockFeed: [Post] = [
        Post(
            id: "mock1",
            author: User.sampleUsers[0],
            content: "Just deployed my first iOS app to the App Store! 🚀 The journey has been incredible. Thanks to everyone who supported me along the way! #iOS #Swift #AppStore",
            mediaURLs: [],
            mediaType: .none,
            likesCount: 156,
            commentsCount: 23,
            sharesCount: 8,
            isLiked: true,
            isBookmarked: false,
            createdAt: Date().addingTimeInterval(-1800),
            location: "San Francisco, CA",
            hashtags: ["iOS", "Swift", "AppStore"]
        ),
        Post(
            id: "mock2",
            author: User.sampleUsers[1],
            content: "Working on some new UI designs today. The creative process is always so fulfilling! What do you think of this color palette? 🎨✨",
            mediaURLs: ["design1.jpg", "design2.jpg"],
            mediaType: .image,
            likesCount: 432,
            commentsCount: 67,
            sharesCount: 34,
            isLiked: false,
            isBookmarked: true,
            createdAt: Date().addingTimeInterval(-3600),
            location: "New York, NY",
            hashtags: ["Design", "UI", "Creative"]
        ),
        Post(
            id: "mock3",
            author: User.sampleUsers[2],
            content: "The future of AI is here! Just reviewed the latest developments in machine learning. The possibilities are endless! 🤖💻 #AI #MachineLearning #Tech",
            mediaURLs: ["ai_video.mp4"],
            mediaType: .video,
            likesCount: 2100,
            commentsCount: 145,
            sharesCount: 289,
            isLiked: true,
            isBookmarked: false,
            createdAt: Date().addingTimeInterval(-5400),
            location: "Austin, TX",
            hashtags: ["AI", "MachineLearning", "Tech"]
        ),
        Post(
            id: "mock4",
            author: User.sampleUsers[3],
            content: "Sunset in Bali is absolutely magical! 🌅 This place has stolen my heart. Can't wait to explore more of Indonesia! #Travel #Bali #Sunset",
            mediaURLs: ["bali1.jpg", "bali2.jpg", "bali3.jpg"],
            mediaType: .image,
            likesCount: 890,
            commentsCount: 78,
            sharesCount: 45,
            isLiked: false,
            isBookmarked: true,
            createdAt: Date().addingTimeInterval(-7200),
            location: "Bali, Indonesia",
            hashtags: ["Travel", "Bali", "Sunset"]
        ),
        Post(
            id: "mock5",
            author: User.sampleUsers[4],
            content: "Today's special: Homemade sourdough bread with artisanal butter! The smell of fresh bread is the best alarm clock! 🍞🧈 #Baking #Sourdough #Foodie",
            mediaURLs: ["bread.jpg"],
            mediaType: .image,
            likesCount: 567,
            commentsCount: 89,
            sharesCount: 23,
            isLiked: true,
            isBookmarked: false,
            createdAt: Date().addingTimeInterval(-9000),
            location: "Paris, France",
            hashtags: ["Baking", "Sourdough", "Foodie"]
        )
    ]
}

extension User {
    static let mockUsers: [User] = [
        User(
            id: "mock1",
            username: "alex_developer",
            displayName: "Alex Developer",
            profileImageURL: nil,
            bio: "Full-stack developer passionate about clean code and user experience 💻",
            followersCount: 3200,
            followingCount: 450,
            isVerified: true,
            joinDate: Date().addingTimeInterval(-1095 * 24 * 60 * 60)
        ),
        User(
            id: "mock2",
            username: "sarah_designer",
            displayName: "Sarah Designer",
            profileImageURL: nil,
            bio: "UI/UX Designer creating beautiful digital experiences 🎨",
            followersCount: 8900,
            followingCount: 1200,
            isVerified: true,
            joinDate: Date().addingTimeInterval(-730 * 24 * 60 * 60)
        ),
        User(
            id: "mock3",
            username: "mike_tech",
            displayName: "Mike Tech",
            profileImageURL: nil,
            bio: "Tech enthusiast and startup founder 🚀",
            followersCount: 15600,
            followingCount: 800,
            isVerified: false,
            joinDate: Date().addingTimeInterval(-500 * 24 * 60 * 60)
        )
    ]
}

extension Comment {
    static let mockComments: [Comment] = [
        Comment(
            id: "mock1",
            author: User.mockUsers[0],
            content: "This is absolutely amazing! Great work! 👏",
            likesCount: 15,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-1800),
            replies: []
        ),
        Comment(
            id: "mock2",
            author: User.mockUsers[1],
            content: "I love the design! The color scheme is perfect! 🎨",
            likesCount: 8,
            isLiked: true,
            createdAt: Date().addingTimeInterval(-3600),
            replies: [
                Comment(
                    id: "mock2.1",
                    author: User.mockUsers[2],
                    content: "Agreed! The typography is also spot on!",
                    likesCount: 3,
                    isLiked: false,
                    createdAt: Date().addingTimeInterval(-1800),
                    replies: []
                )
            ]
        ),
        Comment(
            id: "mock3",
            author: User.mockUsers[2],
            content: "Can't wait to see more of your work! 🔥",
            likesCount: 12,
            isLiked: false,
            createdAt: Date().addingTimeInterval(-5400),
            replies: []
        )
    ]
} 