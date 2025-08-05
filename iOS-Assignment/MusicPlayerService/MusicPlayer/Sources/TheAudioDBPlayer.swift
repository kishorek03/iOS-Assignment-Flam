import Foundation
import Combine
import AVFoundation

// MARK: - TheAudioDB Player
class TheAudioDBPlayer: NSObject, PlayerProtocol {
    // MARK: - Published Properties
    @Published var currentSong: Song?
    @Published var playerState: PlayerState = .stopped
    @Published var currentTime: TimeInterval = 0
    @Published var duration: TimeInterval = 0
    @Published var volume: Float = 1.0
    
    // MARK: - Private Properties
    private var audioPlayer: AVAudioPlayer?
    private var timer: Timer?
    private let audioDBService = TheAudioDBService()
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Publishers
    var statePublisher: AnyPublisher<PlayerState, Never> {
        $playerState.eraseToAnyPublisher()
    }
    
    var timePublisher: AnyPublisher<TimeInterval, Never> {
        $currentTime.eraseToAnyPublisher()
    }
    
    var songPublisher: AnyPublisher<Song?, Never> {
        $currentSong.eraseToAnyPublisher()
    }
    
    // MARK: - Initialization
    override init() {
        super.init()
        setupAudioSession()
    }
    
    // MARK: - Audio Session Setup
    private func setupAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Failed to setup audio session: \(error)")
        }
    }
    
    // MARK: - Playback Controls
    func play() -> AnyPublisher<Void, Error> {
        return Future<Void, Error> { [weak self] promise in
            guard let self = self else {
                promise(.failure(PlayerError.playerNotAvailable))
                return
            }
            
            if let player = self.audioPlayer {
                if player.play() {
                    self.playerState = .playing
                    self.startTimer()
                    promise(.success(()))
                } else {
                    promise(.failure(PlayerError.playbackFailed))
                }
            } else {
                promise(.failure(PlayerError.noSongLoaded))
            }
        }.eraseToAnyPublisher()
    }
    
    func pause() -> AnyPublisher<Void, Error> {
        return Future<Void, Error> { [weak self] promise in
            guard let self = self else {
                promise(.failure(PlayerError.playerNotAvailable))
                return
            }
            
            self.audioPlayer?.pause()
            self.playerState = .paused
            self.stopTimer()
            promise(.success(()))
        }.eraseToAnyPublisher()
    }
    
    func stop() -> AnyPublisher<Void, Error> {
        return Future<Void, Error> { [weak self] promise in
            guard let self = self else {
                promise(.failure(PlayerError.playerNotAvailable))
                return
            }
            
            self.audioPlayer?.stop()
            self.playerState = .stopped
            self.currentTime = 0
            self.stopTimer()
            promise(.success(()))
        }.eraseToAnyPublisher()
    }
    
    func seek(to time: TimeInterval) -> AnyPublisher<Void, Error> {
        return Future<Void, Error> { [weak self] promise in
            guard let self = self else {
                promise(.failure(PlayerError.playerNotAvailable))
                return
            }
            
            guard let player = self.audioPlayer else {
                promise(.failure(PlayerError.noSongLoaded))
                return
            }
            
            let clampedTime = max(0, min(time, player.duration))
            player.currentTime = clampedTime
            self.currentTime = clampedTime
            promise(.success(()))
        }.eraseToAnyPublisher()
    }
    
    func load(song: Song) -> AnyPublisher<Void, Error> {
        return Future<Void, Error> { [weak self] promise in
            guard let self = self else {
                promise(.failure(PlayerError.playerNotAvailable))
                return
            }
            
            // For TheAudioDB, we'll use a mock audio file since the API doesn't provide actual audio files
            // In a real implementation, you would integrate with a music streaming service
            self.loadMockAudio(for: song) { result in
                switch result {
                case .success:
                    self.currentSong = song
                    self.duration = song.duration
                    self.playerState = .ready
                    promise(.success(()))
                case .failure(let error):
                    promise(.failure(error))
                }
            }
        }.eraseToAnyPublisher()
    }
    
    // MARK: - Private Methods
    private func loadMockAudio(for song: Song, completion: @escaping (Result<Void, Error>) -> Void) {
        // Since TheAudioDB doesn't provide actual audio files, we'll create a mock player
        // In a real implementation, you would download or stream the actual audio file
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            guard let self = self else {
                completion(.failure(PlayerError.playerNotAvailable))
                return
            }
            
            // Create a mock audio player with the song duration
            self.audioPlayer = MockAudioPlayer(duration: song.duration)
            completion(.success(()))
        }
    }
    
    private func startTimer() {
        stopTimer()
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self = self, let player = self.audioPlayer else { return }
            
            self.currentTime = player.currentTime
            
            if player.currentTime >= player.duration {
                self.playerState = .finished
                self.stopTimer()
            }
        }
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
}

// MARK: - Mock Audio Player
class MockAudioPlayer: NSObject {
    private var _currentTime: TimeInterval = 0
    private var _duration: TimeInterval
    private var isPlaying = false
    
    init(duration: TimeInterval) {
        self._duration = duration
        super.init()
    }
    
    var currentTime: TimeInterval {
        get { _currentTime }
        set { _currentTime = max(0, min(newValue, _duration)) }
    }
    
    var duration: TimeInterval {
        return _duration
    }
    
    func play() -> Bool {
        isPlaying = true
        return true
    }
    
    func pause() {
        isPlaying = false
    }
    
    func stop() {
        isPlaying = false
        _currentTime = 0
    }
}

// MARK: - Player Errors
enum PlayerError: Error, LocalizedError {
    case playerNotAvailable
    case noSongLoaded
    case playbackFailed
    case audioFileNotFound
    
    var errorDescription: String? {
        switch self {
        case .playerNotAvailable:
            return "Player is not available"
        case .noSongLoaded:
            return "No song is currently loaded"
        case .playbackFailed:
            return "Playback failed"
        case .audioFileNotFound:
            return "Audio file not found"
        }
    }
} 