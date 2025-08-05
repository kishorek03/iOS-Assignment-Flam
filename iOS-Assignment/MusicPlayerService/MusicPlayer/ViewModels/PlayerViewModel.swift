import Foundation
import Combine
import SwiftUI

class PlayerViewModel: ObservableObject {
    @Published var currentSong: Song?
    @Published var playerState: PlayerState = .stopped
    @Published var currentTime: TimeInterval = 0
    @Published var duration: TimeInterval = 0
    @Published var volume: Float = 1.0
    @Published var progress: Double = 0
    @Published var selectedSourceType: SourceType = .local
    @Published var isShowingQueue = false
    @Published var isShowingPlaylists = false
    
    // Queue and playlist management
    @Published var currentQueue: [Song] = []
    @Published var currentIndex: Int = 0
    @Published var playlists: [Playlist] = []
    @Published var shuffleMode: Bool = false
    @Published var repeatMode: QueueManager.RepeatMode = .none
    
    // UI state
    @Published var isSeeking = false
    @Published var showError = false
    @Published var errorMessage = ""
    
    private let playerManager = PlayerStateManager.shared
    private let queueManager = QueueManager()
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        setupBindings()
        setupInitialPlayer()
    }
    
    // MARK: - Setup
    
    private func setupBindings() {
        // Bind to player manager
        playerManager.$currentSong
            .receive(on: DispatchQueue.main)
            .assign(to: \.currentSong, on: self)
            .store(in: &cancellables)
        
        playerManager.$playerState
            .receive(on: DispatchQueue.main)
            .assign(to: \.playerState, on: self)
            .store(in: &cancellables)
        
        playerManager.$currentTime
            .receive(on: DispatchQueue.main)
            .sink { [weak self] time in
                self?.currentTime = time
                self?.updateProgress()
            }
            .store(in: &cancellables)
        
        playerManager.$duration
            .receive(on: DispatchQueue.main)
            .assign(to: \.duration, on: self)
            .store(in: &cancellables)
        
        playerManager.$volume
            .receive(on: DispatchQueue.main)
            .assign(to: \.volume, on: self)
            .store(in: &cancellables)
        
        // Bind to queue manager
        queueManager.$currentQueue
            .receive(on: DispatchQueue.main)
            .assign(to: \.currentQueue, on: self)
            .store(in: &cancellables)
        
        queueManager.$currentIndex
            .receive(on: DispatchQueue.main)
            .assign(to: \.currentIndex, on: self)
            .store(in: &cancellables)
        
        queueManager.$playlists
            .receive(on: DispatchQueue.main)
            .assign(to: \.playlists, on: self)
            .store(in: &cancellables)
        
        queueManager.$shuffleMode
            .receive(on: DispatchQueue.main)
            .assign(to: \.shuffleMode, on: self)
            .store(in: &cancellables)
        
        queueManager.$repeatMode
            .receive(on: DispatchQueue.main)
            .assign(to: \.repeatMode, on: self)
            .store(in: &cancellables)
    }
    
    private func setupInitialPlayer() {
        playerManager.switchToPlayer(for: selectedSourceType)
    }
    
    // MARK: - Public Methods
    
    func switchSourceType(_ sourceType: SourceType) {
        selectedSourceType = sourceType
        playerManager.switchToPlayer(for: sourceType)
    }
    
    func play() {
        playerManager.play()
    }
    
    func pause() {
        playerManager.pause()
    }
    
    func stop() {
        playerManager.stop()
    }
    
    func seek(to progress: Double) {
        let time = duration * progress
        playerManager.seek(to: time)
    }
    
    func seekToTime(_ time: TimeInterval) {
        playerManager.seek(to: time)
    }
    
    func setVolume(_ newVolume: Float) {
        playerManager.setVolume(newVolume)
    }
    
    func loadSong(_ song: Song) {
        playerManager.loadSong(song)
    }
    
    func playSong(_ song: Song) {
        loadSong(song)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.play()
        }
    }
    
    // MARK: - Queue Management
    
    func addToQueue(_ song: Song) {
        queueManager.addToQueue(song)
        playerManager.addToQueue(song)
    }
    
    func removeFromQueue(at index: Int) {
        queueManager.removeFromQueue(at: index)
        playerManager.removeFromQueue(at: index)
    }
    
    func moveInQueue(from sourceIndex: Int, to destinationIndex: Int) {
        queueManager.moveInQueue(from: sourceIndex, to: destinationIndex)
        playerManager.moveInQueue(from: sourceIndex, to: destinationIndex)
    }
    
    func playNext() {
        queueManager.playNext()
    }
    
    func playPrevious() {
        queueManager.playPrevious()
    }
    
    func toggleShuffle() {
        queueManager.toggleShuffle()
    }
    
    func cycleRepeatMode() {
        queueManager.cycleRepeatMode()
    }
    
    // MARK: - Playlist Management
    
    func createPlaylist(name: String, description: String?, songs: [Song]) {
        queueManager.createPlaylist(name: name, description: description, songs: songs)
    }
    
    func addToPlaylist(_ song: Song, playlistId: String) {
        queueManager.addToPlaylist(song, playlistId: playlistId)
    }
    
    func removeFromPlaylist(_ song: Song, playlistId: String) {
        queueManager.removeFromPlaylist(song, playlistId: playlistId)
    }
    
    func playPlaylist(_ playlist: Playlist, startIndex: Int = 0) {
        queueManager.playPlaylist(playlist, startIndex: startIndex)
    }
    
    // MARK: - UI Actions
    
    func toggleQueue() {
        isShowingQueue.toggle()
    }
    
    func togglePlaylists() {
        isShowingPlaylists.toggle()
    }
    
    func selectSong(_ song: Song) {
        playSong(song)
    }
    
    // MARK: - Private Methods
    
    private func updateProgress() {
        guard duration > 0 else { return }
        progress = currentTime / duration
    }
    
    // MARK: - Computed Properties
    
    var formattedCurrentTime: String {
        let minutes = Int(currentTime) / 60
        let seconds = Int(currentTime) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
    
    var formattedDuration: String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
    
    var canPlayNext: Bool {
        return currentIndex < currentQueue.count - 1 || repeatMode != .none
    }
    
    var canPlayPrevious: Bool {
        return currentIndex > 0 || repeatMode != .none
    }
    
    var isPlaying: Bool {
        return playerState == .playing
    }
    
    var isPaused: Bool {
        return playerState == .paused
    }
    
    var isLoading: Bool {
        return playerState == .loading
    }
    
    var hasError: Bool {
        return playerState == .error
    }
} 