import Foundation
import Combine

// MARK: - Singleton Player Manager
class PlayerStateManager: ObservableObject {
    static let shared = PlayerStateManager()
    
    @Published var currentPlayer: PlayerProtocol?
    @Published var currentSong: Song?
    @Published var playerState: PlayerState = .stopped
    @Published var currentTime: TimeInterval = 0
    @Published var duration: TimeInterval = 0
    @Published var volume: Float = 1.0
    @Published var queue: [Song] = []
    @Published var currentIndex: Int = 0
    
    private var cancellables = Set<AnyCancellable>()
    private var currentPlayerCancellables = Set<AnyCancellable>()
    
    private init() {
        setupAudioSession()
    }
    
    // MARK: - Public Methods
    
    func switchToPlayer(for sourceType: SourceType) {
        // Stop current player if exists
        if let currentPlayer = currentPlayer {
            currentPlayer.stop()
                .sink(receiveCompletion: { _ in }, receiveValue: {})
                .store(in: &cancellables)
        }
        
        // Create new player
        let newPlayer = PlayerFactory.createPlayer(for: sourceType)
        currentPlayer = newPlayer
        
        // Subscribe to new player's state
        subscribeToPlayer(newPlayer)
    }
    
    func play() {
        guard let player = currentPlayer else { return }
        
        player.play()
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        print("Play error: \(error)")
                    }
                },
                receiveValue: {}
            )
            .store(in: &cancellables)
    }
    
    func pause() {
        guard let player = currentPlayer else { return }
        
        player.pause()
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        print("Pause error: \(error)")
                    }
                },
                receiveValue: {}
            )
            .store(in: &cancellables)
    }
    
    func stop() {
        guard let player = currentPlayer else { return }
        
        player.stop()
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        print("Stop error: \(error)")
                    }
                },
                receiveValue: {}
            )
            .store(in: &cancellables)
    }
    
    func seek(to time: TimeInterval) {
        guard let player = currentPlayer else { return }
        
        player.seek(to: time)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        print("Seek error: \(error)")
                    }
                },
                receiveValue: {}
            )
            .store(in: &cancellables)
    }
    
    func loadSong(_ song: Song) {
        guard let player = currentPlayer else { return }
        
        player.load(song: song)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        print("Load error: \(error)")
                    }
                },
                receiveValue: {}
            )
            .store(in: &cancellables)
    }
    
    // MARK: - Queue Management
    
    func addToQueue(_ song: Song) {
        queue.append(song)
    }
    
    func removeFromQueue(at index: Int) {
        guard index < queue.count else { return }
        queue.remove(at: index)
        
        if index <= currentIndex && currentIndex > 0 {
            currentIndex -= 1
        }
    }
    
    func moveInQueue(from sourceIndex: Int, to destinationIndex: Int) {
        guard sourceIndex < queue.count && destinationIndex < queue.count else { return }
        
        let song = queue.remove(at: sourceIndex)
        queue.insert(song, at: destinationIndex)
        
        // Update current index if needed
        if sourceIndex == currentIndex {
            currentIndex = destinationIndex
        } else if sourceIndex < currentIndex && destinationIndex >= currentIndex {
            currentIndex -= 1
        } else if sourceIndex > currentIndex && destinationIndex <= currentIndex {
            currentIndex += 1
        }
    }
    
    func playNext() {
        guard currentIndex < queue.count - 1 else { return }
        currentIndex += 1
        let nextSong = queue[currentIndex]
        loadSong(nextSong)
    }
    
    func playPrevious() {
        guard currentIndex > 0 else { return }
        currentIndex -= 1
        let previousSong = queue[currentIndex]
        loadSong(previousSong)
    }
    
    func setVolume(_ newVolume: Float) {
        volume = max(0, min(1, newVolume))
        currentPlayer?.volume = volume
    }
    
    // MARK: - Private Methods
    
    private func setupAudioSession() {
        // Audio session is managed by AudioSessionManager
        _ = AudioSessionManager.shared
    }
    
    private func subscribeToPlayer(_ player: PlayerProtocol) {
        // Clear previous subscriptions
        currentPlayerCancellables.removeAll()
        
        // Subscribe to player state
        player.statePublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] state in
                self?.playerState = state
            }
            .store(in: &currentPlayerCancellables)
        
        // Subscribe to time updates
        player.timePublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] time in
                self?.currentTime = time
            }
            .store(in: &currentPlayerCancellables)
        
        // Subscribe to song changes
        player.songPublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] song in
                self?.currentSong = song
                if let song = song {
                    self?.duration = song.duration
                }
            }
            .store(in: &currentPlayerCancellables)
        
        // Subscribe to volume changes
        player.$volume
            .receive(on: DispatchQueue.main)
            .sink { [weak self] volume in
                self?.volume = volume
            }
            .store(in: &currentPlayerCancellables)
    }
} 