import Foundation

enum SourceType: String, CaseIterable, Identifiable {
    case local = "Local Files"
    case spotify = "Spotify"
    case audioDB = "TheAudioDB"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .local:
            return "music.note.list"
        case .spotify:
            return "music.note"
        case .audioDB:
            return "music.mic"
        }
    }
    
    var color: String {
        switch self {
        case .local:
            return "blue"
        case .spotify:
            return "green"
        case .audioDB:
            return "purple"
        }
    }
} 