import Foundation

enum PlayerState: String, CaseIterable {
    case stopped = "Stopped"
    case playing = "Playing"
    case paused = "Paused"
    case loading = "Loading"
    case error = "Error"
    
    var icon: String {
        switch self {
        case .stopped:
            return "stop.fill"
        case .playing:
            return "pause.fill"
        case .paused:
            return "play.fill"
        case .loading:
            return "clock.fill"
        case .error:
            return "exclamationmark.triangle.fill"
        }
    }
    
    var color: String {
        switch self {
        case .stopped:
            return "gray"
        case .playing:
            return "green"
        case .paused:
            return "orange"
        case .loading:
            return "blue"
        case .error:
            return "red"
        }
    }
} 