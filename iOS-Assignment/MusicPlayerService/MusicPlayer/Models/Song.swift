import Foundation
import SwiftUI

struct Song: Identifiable, Codable, Equatable {
    let id: String
    let title: String
    let artist: String
    let album: String
    let duration: TimeInterval
    let artworkURL: String?
    let sourceType: SourceType
    let url: String
    
    // Computed properties
    var formattedDuration: String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
    
    var displayTitle: String {
        return title.isEmpty ? "Unknown Track" : title
    }
    
    var displayArtist: String {
        return artist.isEmpty ? "Unknown Artist" : artist
    }
    
    // Mock data
    static let sampleSongs: [Song] = [
        Song(
            id: "1",
            title: "Bohemian Rhapsody",
            artist: "Queen",
            album: "A Night at the Opera",
            duration: 354,
            artworkURL: nil,
            sourceType: .local,
            url: "sample1.mp3"
        ),
        Song(
            id: "2",
            title: "Hotel California",
            artist: "Eagles",
            album: "Hotel California",
            duration: 391,
            artworkURL: nil,
            sourceType: .spotify,
            url: "sample2.mp3"
        ),
        Song(
            id: "3",
            title: "Stairway to Heaven",
            artist: "Led Zeppelin",
            album: "Led Zeppelin IV",
            duration: 482,
            artworkURL: nil,
            sourceType: .local,
            url: "sample3.mp3"
        ),
        Song(
            id: "4",
            title: "Imagine",
            artist: "John Lennon",
            album: "Imagine",
            duration: 183,
            artworkURL: nil,
            sourceType: .spotify,
            url: "sample4.mp3"
        ),
        Song(
            id: "5",
            title: "Hey Jude",
            artist: "The Beatles",
            album: "The Beatles 1967-1970",
            duration: 431,
            artworkURL: nil,
            sourceType: .local,
            url: "sample5.mp3"
        )
    ]
} 