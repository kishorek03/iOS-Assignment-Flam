import Foundation

struct User: Identifiable, Codable, Equatable {
    let id: String
    let username: String
    let displayName: String
    let profileImageURL: String?
    let bio: String?
    let followersCount: Int
    let followingCount: Int
    let isVerified: Bool
    let joinDate: Date
    
    var formattedFollowersCount: String {
        if followersCount >= 1000000 {
            return String(format: "%.1fM", Double(followersCount) / 1000000.0)
        } else if followersCount >= 1000 {
            return String(format: "%.1fK", Double(followersCount) / 1000.0)
        } else {
            return "\(followersCount)"
        }
    }
    
    var formattedJoinDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM yyyy"
        return formatter.string(from: joinDate)
    }
    
    // Mock users
    static let sampleUsers: [User] = [
        User(
            id: "1",
            username: "john_doe",
            displayName: "John Doe",
            profileImageURL: nil,
            bio: "Software developer and coffee enthusiast ☕️",
            followersCount: 1250,
            followingCount: 890,
            isVerified: false,
            joinDate: Date().addingTimeInterval(-365 * 24 * 60 * 60)
        ),
        User(
            id: "2",
            username: "jane_smith",
            displayName: "Jane Smith",
            profileImageURL: nil,
            bio: "Designer and artist 🎨",
            followersCount: 8900,
            followingCount: 1200,
            isVerified: true,
            joinDate: Date().addingTimeInterval(-730 * 24 * 60 * 60)
        ),
        User(
            id: "3",
            username: "tech_guru",
            displayName: "Tech Guru",
            profileImageURL: nil,
            bio: "Tech enthusiast and blogger 📱💻",
            followersCount: 45000,
            followingCount: 500,
            isVerified: true,
            joinDate: Date().addingTimeInterval(-1095 * 24 * 60 * 60)
        ),
        User(
            id: "4",
            username: "travel_lover",
            displayName: "Travel Lover",
            profileImageURL: nil,
            bio: "Exploring the world one city at a time ✈️🌍",
            followersCount: 15600,
            followingCount: 800,
            isVerified: false,
            joinDate: Date().addingTimeInterval(-500 * 24 * 60 * 60)
        ),
        User(
            id: "5",
            username: "foodie_chef",
            displayName: "Foodie Chef",
            profileImageURL: nil,
            bio: "Professional chef sharing delicious recipes 👨‍🍳",
            followersCount: 78000,
            followingCount: 300,
            isVerified: true,
            joinDate: Date().addingTimeInterval(-1460 * 24 * 60 * 60)
        )
    ]
} 