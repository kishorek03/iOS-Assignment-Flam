import Foundation
import Combine

class QueueManager: ObservableObject {
    @Published var currentQueue: [Song] = []
    @Published var currentIndex: Int = 0
    @Published var playlists: [Playlist] = []
    @Published var shuffleMode: Bool = false
    @Published var repeatMode: RepeatMode = .none
    
    private var originalQueue: [Song] = []
    private var cancellables = Set<AnyCancellable>()
    
    enum RepeatMode: String, CaseIterable {
        case none = "None"
        case one = "One"
        case all = "All"
        
        var icon: String {
            switch self {
            case .none:
                return "repeat"
            case .one:
                return "repeat.1"
            case .all:
                return "repeat"
            }
        }
    }
    
    init() {
        loadSampleData()
    }
    
    // MARK: - Queue Management
    
    func setQueue(_ songs: [Song], startIndex: Int = 0) {
        originalQueue = songs
        currentQueue = shuffleMode ? songs.shuffled() : songs
        currentIndex = startIndex
    }
    
    func addToQueue(_ song: Song) {
        currentQueue.append(song)
        if !shuffleMode {
            originalQueue.append(song)
        }
    }
    
    func removeFromQueue(at index: Int) {
        guard index < currentQueue.count else { return }
        
        let removedSong = currentQueue.remove(at: index)
        
        // Update original queue if not in shuffle mode
        if !shuffleMode, let originalIndex = originalQueue.firstIndex(where: { $0.id == removedSong.id }) {
            originalQueue.remove(at: originalIndex)
        }
        
        // Adjust current index
        if index <= currentIndex && currentIndex > 0 {
            currentIndex -= 1
        }
    }
    
    func moveInQueue(from sourceIndex: Int, to destinationIndex: Int) {
        guard sourceIndex < currentQueue.count && destinationIndex < currentQueue.count else { return }
        
        let song = currentQueue.remove(at: sourceIndex)
        currentQueue.insert(song, at: destinationIndex)
        
        // Update original queue if not in shuffle mode
        if !shuffleMode {
            if let originalIndex = originalQueue.firstIndex(where: { $0.id == song.id }) {
                originalQueue.remove(at: originalIndex)
                originalQueue.insert(song, at: destinationIndex)
            }
        }
        
        // Update current index if needed
        if sourceIndex == currentIndex {
            currentIndex = destinationIndex
        } else if sourceIndex < currentIndex && destinationIndex >= currentIndex {
            currentIndex -= 1
        } else if sourceIndex > currentIndex && destinationIndex <= currentIndex {
            currentIndex += 1
        }
    }
    
    func getCurrentSong() -> Song? {
        guard currentIndex < currentQueue.count else { return nil }
        return currentQueue[currentIndex]
    }
    
    func getNextSong() -> Song? {
        guard currentIndex < currentQueue.count - 1 else {
            // Handle repeat mode
            switch repeatMode {
            case .none:
                return nil
            case .one:
                return getCurrentSong()
            case .all:
                currentIndex = 0
                return getCurrentSong()
            }
        }
        return currentQueue[currentIndex + 1]
    }
    
    func getPreviousSong() -> Song? {
        guard currentIndex > 0 else {
            // Handle repeat mode
            switch repeatMode {
            case .none:
                return nil
            case .one:
                return getCurrentSong()
            case .all:
                currentIndex = currentQueue.count - 1
                return getCurrentSong()
            }
        }
        return currentQueue[currentIndex - 1]
    }
    
    func playNext() {
        if let nextSong = getNextSong() {
            if repeatMode != .one {
                currentIndex += 1
            }
            // Notify player to load the song
            PlayerStateManager.shared.loadSong(nextSong)
        }
    }
    
    func playPrevious() {
        if let previousSong = getPreviousSong() {
            if repeatMode != .one {
                currentIndex -= 1
            }
            // Notify player to load the song
            PlayerStateManager.shared.loadSong(previousSong)
        }
    }
    
    // MARK: - Shuffle Management
    
    func toggleShuffle() {
        shuffleMode.toggle()
        
        if shuffleMode {
            // Create shuffled queue
            currentQueue = originalQueue.shuffled()
            // Find current song in shuffled queue
            if let currentSong = getCurrentSong() {
                currentIndex = currentQueue.firstIndex(where: { $0.id == currentSong.id }) ?? 0
            }
        } else {
            // Restore original order
            currentQueue = originalQueue
            // Find current song in original queue
            if let currentSong = getCurrentSong() {
                currentIndex = originalQueue.firstIndex(where: { $0.id == currentSong.id }) ?? 0
            }
        }
    }
    
    // MARK: - Repeat Management
    
    func cycleRepeatMode() {
        switch repeatMode {
        case .none:
            repeatMode = .one
        case .one:
            repeatMode = .all
        case .all:
            repeatMode = .none
        }
    }
    
    // MARK: - Playlist Management
    
    func createPlaylist(name: String, description: String?, songs: [Song]) {
        let playlist = Playlist(
            id: UUID().uuidString,
            name: name,
            description: description,
            songs: songs,
            artworkURL: nil,
            createdAt: Date()
        )
        playlists.append(playlist)
    }
    
    func addToPlaylist(_ song: Song, playlistId: String) {
        guard let index = playlists.firstIndex(where: { $0.id == playlistId }) else { return }
        playlists[index] = Playlist(
            id: playlists[index].id,
            name: playlists[index].name,
            description: playlists[index].description,
            songs: playlists[index].songs + [song],
            artworkURL: playlists[index].artworkURL,
            createdAt: playlists[index].createdAt
        )
    }
    
    func removeFromPlaylist(_ song: Song, playlistId: String) {
        guard let index = playlists.firstIndex(where: { $0.id == playlistId }) else { return }
        let filteredSongs = playlists[index].songs.filter { $0.id != song.id }
        playlists[index] = Playlist(
            id: playlists[index].id,
            name: playlists[index].name,
            description: playlists[index].description,
            songs: filteredSongs,
            artworkURL: playlists[index].artworkURL,
            createdAt: playlists[index].createdAt
        )
    }
    
    func playPlaylist(_ playlist: Playlist, startIndex: Int = 0) {
        setQueue(playlist.songs, startIndex: startIndex)
        if let firstSong = getCurrentSong() {
            PlayerStateManager.shared.loadSong(firstSong)
        }
    }
    
    // MARK: - Private Methods
    
    private func loadSampleData() {
        playlists = Playlist.samplePlaylists
        setQueue(Song.sampleSongs)
    }
} 