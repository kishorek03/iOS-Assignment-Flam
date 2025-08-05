import Foundation

// MARK: - Sample Data for Social Media Feed Testing
struct SampleData {
    
    // MARK: - Sample Users
    static let sampleUsers: [User] = [
        User(
            id: "1",
            username: "john_doe",
            displayName: "John Doe",
            bio: "Software engineer by day, musician by night. Building the future one line of code at a time. 🚀",
            avatarURL: "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face",
            followersCount: 1250,
            followingCount: 890,
            postsCount: 45,
            isVerified: true,
            isFollowing: false
        ),
        User(
            id: "2",
            username: "jane_smith",
            displayName: "Jane Smith",
            bio: "Digital artist and coffee enthusiast. Creating beautiful designs and sharing my journey. ✨",
            avatarURL: "https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150&h=150&fit=crop&crop=face",
            followersCount: 3200,
            followingCount: 1200,
            postsCount: 89,
            isVerified: true,
            isFollowing: true
        ),
        User(
            id: "3",
            username: "tech_guru",
            displayName: "Tech Guru",
            bio: "Tech enthusiast sharing the latest in AI, machine learning, and software development. 🤖",
            avatarURL: "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face",
            followersCount: 8900,
            followingCount: 450,
            postsCount: 156,
            isVerified: true,
            isFollowing: true
        ),
        User(
            id: "4",
            username: "travel_lover",
            displayName: "Travel Lover",
            bio: "Exploring the world one destination at a time. Adventure seeker and photography lover. 📸",
            avatarURL: "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face",
            followersCount: 5600,
            followingCount: 780,
            postsCount: 234,
            isVerified: false,
            isFollowing: false
        ),
        User(
            id: "5",
            username: "foodie_chef",
            displayName: "Chef Maria",
            bio: "Professional chef sharing delicious recipes and cooking tips. Food is love! 👨‍🍳",
            avatarURL: "https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?w=150&h=150&fit=crop&crop=face",
            followersCount: 7800,
            followingCount: 320,
            postsCount: 189,
            isVerified: true,
            isFollowing: false
        )
    ]
    
    // MARK: - Sample Posts
    static let samplePosts: [Post] = [
        Post(
            id: "1",
            author: sampleUsers[0],
            content: "Just finished building a new iOS app with SwiftUI! The new declarative syntax is absolutely amazing. Can't wait to share more details about the development process. #iOS #SwiftUI #MobileDev",
            mediaURLs: [
                "https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?w=600&h=400&fit=crop",
                "https://images.unsplash.com/photo-1551650975-87deedd944c3?w=600&h=400&fit=crop"
            ],
            likesCount: 245,
            commentsCount: 18,
            sharesCount: 12,
            timestamp: Date().addingTimeInterval(-3600),
            isLiked: false,
            isBookmarked: false
        ),
        Post(
            id: "2",
            author: sampleUsers[1],
            content: "Working on a new digital art piece inspired by nature. The colors and textures are coming together beautifully. What do you think? 🎨✨",
            mediaURLs: [
                "https://images.unsplash.com/photo-1541961017774-22349e4a1262?w=600&h=400&fit=crop"
            ],
            likesCount: 567,
            commentsCount: 34,
            sharesCount: 23,
            timestamp: Date().addingTimeInterval(-7200),
            isLiked: true,
            isBookmarked: true
        ),
        Post(
            id: "3",
            author: sampleUsers[2],
            content: "The future of AI is here! Just attended an amazing conference on machine learning and the possibilities are endless. Here are some key takeaways from the event. #AI #MachineLearning #TechConference",
            mediaURLs: [
                "https://images.unsplash.com/photo-1485827404703-89b55fcc595e?w=600&h=400&fit=crop",
                "https://images.unsplash.com/photo-1518709268805-4e9042af2176?w=600&h=400&fit=crop",
                "https://images.unsplash.com/photo-1555949963-ff9fe0c870eb?w=600&h=400&fit=crop"
            ],
            likesCount: 1234,
            commentsCount: 67,
            sharesCount: 89,
            timestamp: Date().addingTimeInterval(-10800),
            isLiked: false,
            isBookmarked: false
        ),
        Post(
            id: "4",
            author: sampleUsers[3],
            content: "Sunset in Bali was absolutely magical today! The colors were incredible and the atmosphere was so peaceful. This is why I love traveling - moments like these make everything worth it. 🌅 #Bali #Travel #Sunset",
            mediaURLs: [
                "https://images.unsplash.com/photo-1537953773345-d172ccf13cf1?w=600&h=400&fit=crop"
            ],
            likesCount: 890,
            commentsCount: 45,
            sharesCount: 67,
            timestamp: Date().addingTimeInterval(-14400),
            isLiked: true,
            isBookmarked: false
        ),
        Post(
            id: "5",
            author: sampleUsers[4],
            content: "Today's special: Homemade pasta with truffle sauce and fresh herbs. The secret is in the sauce! Here's the recipe for all you food lovers out there. Bon appétit! 🍝 #Cooking #Pasta #Foodie",
            mediaURLs: [
                "https://images.unsplash.com/photo-1621996346565-e3dbc353d2e5?w=600&h=400&fit=crop",
                "https://images.unsplash.com/photo-1551183053-bf91a1d81141?w=600&h=400&fit=crop"
            ],
            likesCount: 1456,
            commentsCount: 89,
            sharesCount: 123,
            timestamp: Date().addingTimeInterval(-18000),
            isLiked: false,
            isBookmarked: true
        ),
        Post(
            id: "6",
            author: sampleUsers[0],
            content: "Late night coding session! Working on some new features for the app. Coffee and good music make everything better. What's your favorite coding playlist? ☕️ #Coding #Developer #NightCoding",
            mediaURLs: [],
            likesCount: 123,
            commentsCount: 15,
            sharesCount: 8,
            timestamp: Date().addingTimeInterval(-21600),
            isLiked: true,
            isBookmarked: false
        ),
        Post(
            id: "7",
            author: sampleUsers[1],
            content: "New art collection dropping soon! I've been working on this series for months and I'm so excited to share it with you all. Here's a sneak peek! 🎨 #Art #NewCollection #SneakPeek",
            mediaURLs: [
                "https://images.unsplash.com/photo-1547826039-bfc35e0f1ea8?w=600&h=400&fit=crop",
                "https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=600&h=400&fit=crop",
                "https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=600&h=400&fit=crop",
                "https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=600&h=400&fit=crop"
            ],
            likesCount: 789,
            commentsCount: 56,
            sharesCount: 34,
            timestamp: Date().addingTimeInterval(-25200),
            isLiked: false,
            isBookmarked: true
        ),
        Post(
            id: "8",
            author: sampleUsers[2],
            content: "Just published a new article about the impact of AI on modern software development. The industry is evolving so rapidly! Check it out and let me know your thoughts. #AI #SoftwareDevelopment #Tech",
            mediaURLs: [
                "https://images.unsplash.com/photo-1518709268805-4e9042af2176?w=600&h=400&fit=crop"
            ],
            likesCount: 456,
            commentsCount: 28,
            sharesCount: 45,
            timestamp: Date().addingTimeInterval(-28800),
            isLiked: true,
            isBookmarked: false
        )
    ]
    
    // MARK: - Sample Comments
    static let sampleComments: [Comment] = [
        Comment(
            id: "1",
            postId: "1",
            author: sampleUsers[1],
            content: "This looks amazing! SwiftUI is definitely the future of iOS development. Can't wait to see more! 👏",
            likesCount: 12,
            timestamp: Date().addingTimeInterval(-1800),
            isLiked: false
        ),
        Comment(
            id: "2",
            postId: "1",
            author: sampleUsers[2],
            content: "Great work! What was the most challenging part of the development process?",
            likesCount: 8,
            timestamp: Date().addingTimeInterval(-2400),
            isLiked: true
        ),
        Comment(
            id: "3",
            postId: "2",
            author: sampleUsers[3],
            content: "The colors are absolutely stunning! You have such a unique style. 😍",
            likesCount: 23,
            timestamp: Date().addingTimeInterval(-3600),
            isLiked: false
        ),
        Comment(
            id: "4",
            postId: "2",
            author: sampleUsers[4],
            content: "This is beautiful! Do you take commissions?",
            likesCount: 15,
            timestamp: Date().addingTimeInterval(-4200),
            isLiked: true
        ),
        Comment(
            id: "5",
            postId: "3",
            author: sampleUsers[0],
            content: "Fascinating insights! AI is definitely transforming the way we approach software development.",
            likesCount: 34,
            timestamp: Date().addingTimeInterval(-5400),
            isLiked: false
        ),
        Comment(
            id: "6",
            postId: "3",
            author: sampleUsers[1],
            content: "Thanks for sharing! Which conference was this? I'd love to attend next time.",
            likesCount: 18,
            timestamp: Date().addingTimeInterval(-6000),
            isLiked: true
        ),
        Comment(
            id: "7",
            postId: "4",
            author: sampleUsers[2],
            content: "Breathtaking! Bali is definitely on my bucket list now. 📸",
            likesCount: 45,
            timestamp: Date().addingTimeInterval(-7200),
            isLiked: false
        ),
        Comment(
            id: "8",
            postId: "5",
            author: sampleUsers[3],
            content: "This looks absolutely delicious! Can you share the recipe? 😋",
            likesCount: 67,
            timestamp: Date().addingTimeInterval(-9000),
            isLiked: true
        )
    ]
    
    // MARK: - Sample Feed Response
    static let sampleFeedResponse: FeedResponse = FeedResponse(
        posts: samplePosts,
        hasMore: true,
        nextCursor: "next_page_token_123"
    )
    
    // MARK: - Generate More Posts
    static func generateMorePosts() -> [Post] {
        let additionalPosts = [
            Post(
                id: "9",
                author: sampleUsers[3],
                content: "Exploring the ancient temples of Angkor Wat today. The history and architecture here is absolutely incredible. Every corner tells a story. 🏛️ #Cambodia #AngkorWat #Travel",
                mediaURLs: [
                    "https://images.unsplash.com/photo-1552465011-b4e21bf6e79a?w=600&h=400&fit=crop",
                    "https://images.unsplash.com/photo-1552465011-b4e21bf6e79a?w=600&h=400&fit=crop"
                ],
                likesCount: 678,
                commentsCount: 42,
                sharesCount: 56,
                timestamp: Date().addingTimeInterval(-32400),
                isLiked: false,
                isBookmarked: false
            ),
            Post(
                id: "10",
                author: sampleUsers[4],
                content: "Sunday brunch special: Eggs Benedict with homemade hollandaise sauce and fresh herbs from the garden. Perfect way to start the day! 🍳 #Brunch #Cooking #Sunday",
                mediaURLs: [
                    "https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=600&h=400&fit=crop"
                ],
                likesCount: 923,
                commentsCount: 67,
                sharesCount: 89,
                timestamp: Date().addingTimeInterval(-36000),
                isLiked: true,
                isBookmarked: false
            )
        ]
        return additionalPosts
    }
    
    // MARK: - Generate Comments for Post
    static func generateComments(for postId: String) -> [Comment] {
        return sampleComments.filter { $0.postId == postId }
    }
    
    // MARK: - Search Users
    static func searchUsers(query: String) -> [User] {
        let lowercaseQuery = query.lowercased()
        return sampleUsers.filter { user in
            user.displayName.lowercased().contains(lowercaseQuery) ||
            user.username.lowercased().contains(lowercaseQuery) ||
            user.bio.lowercased().contains(lowercaseQuery)
        }
    }
    
    // MARK: - Get User Posts
    static func getUserPosts(userId: String) -> [Post] {
        return samplePosts.filter { $0.author.id == userId }
    }
    
    // MARK: - Get Trending Posts
    static func getTrendingPosts() -> [Post] {
        return samplePosts.sorted { $0.likesCount > $1.likesCount }
    }
    
    // MARK: - Get Recent Posts
    static func getRecentPosts() -> [Post] {
        return samplePosts.sorted { $0.timestamp > $1.timestamp }
    }
} 