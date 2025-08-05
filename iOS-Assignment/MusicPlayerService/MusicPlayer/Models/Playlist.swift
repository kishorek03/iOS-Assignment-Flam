import Foundation

struct Playlist: Identifiable, Codable {
    let id: String
    let name: String
    let description: String?
    let songs: [Song]
    let artworkURL: String?
    let createdAt: Date
    
    var totalDuration: TimeInterval {
        songs.reduce(0) { $0 + $1.duration }
    }
    
    var formattedTotalDuration: String {
        let minutes = Int(totalDuration) / 60
        let seconds = Int(totalDuration) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
    
    // Mock playlists
    static let samplePlaylists: [Playlist] = [
        Playlist(
            id: "1",
            name: "Classic Rock",
            description: "The best classic rock songs",
            songs: Array(Song.sampleSongs.prefix(3)),
            artworkURL: nil,
            createdAt: Date()
        ),
        Playlist(
            id: "2",
            name: "Chill Vibes",
            description: "Relaxing music for your day",
            songs: Array(Song.sampleSongs.suffix(2)),
            artworkURL: nil,
            createdAt: Date()
        )
    ]
} 