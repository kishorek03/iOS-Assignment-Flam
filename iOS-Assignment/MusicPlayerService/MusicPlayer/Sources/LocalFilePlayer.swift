import Foundation
import Combine
import AVFoundation

class LocalFilePlayer: NSObject, PlayerProtocol {
    @Published var currentSong: Song?
    @Published var playerState: PlayerState = .stopped
    @Published var currentTime: TimeInterval = 0
    @Published var duration: TimeInterval = 0
    @Published var volume: Float = 1.0
    
    private var player: AVAudioPlayer?
    private var timer: Timer?
    private let stateSubject = PassthroughSubject<PlayerState, Never>()
    private let timeSubject = PassthroughSubject<TimeInterval, Never>()
    private let songSubject = PassthroughSubject<Song?, Never>()
    
    override init() {
        super.init()
        setupAudioSession()
    }
    
    // MARK: - PlayerProtocol Implementation
    
    var statePublisher: AnyPublisher<PlayerState, Never> {
        stateSubject.eraseToAnyPublisher()
    }
    
    var timePublisher: AnyPublisher<TimeInterval, Never> {
        timeSubject.eraseToAnyPublisher()
    }
    
    var songPublisher: AnyPublisher<Song?, Never> {
        songSubject.eraseToAnyPublisher()
    }
    
    func play() -> AnyPublisher<Void, Error> {
        return Future<Void, Error> { [weak self] promise in
            guard let self = self else {
                promise(.failure(PlayerError.playerNotAvailable))
                return
            }
            
            do {
                if self.player?.play() == true {
                    self.playerState = .playing
                    self.stateSubject.send(.playing)
                    self.startTimer()
                    promise(.success(()))
                } else {
                    promise(.failure(PlayerError.playbackFailed))
                }
            } catch {
                promise(.failure(error))
            }
        }.eraseToAnyPublisher()
    }
    
    func pause() -> AnyPublisher<Void, Error> {
        return Future<Void, Error> { [weak self] promise in
            guard let self = self else {
                promise(.failure(PlayerError.playerNotAvailable))
                return
            }
            
            self.player?.pause()
            self.playerState = .paused
            self.stateSubject.send(.paused)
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
            
            self.player?.stop()
            self.playerState = .stopped
            self.stateSubject.send(.stopped)
            self.stopTimer()
            self.currentTime = 0
            self.timeSubject.send(0)
            promise(.success(()))
        }.eraseToAnyPublisher()
    }
    
    func seek(to time: TimeInterval) -> AnyPublisher<Void, Error> {
        return Future<Void, Error> { [weak self] promise in
            guard let self = self, let player = self.player else {
                promise(.failure(PlayerError.playerNotAvailable))
                return
            }
            
            player.currentTime = time
            self.currentTime = time
            self.timeSubject.send(time)
            promise(.success(()))
        }.eraseToAnyPublisher()
    }
    
    func load(song: Song) -> AnyPublisher<Void, Error> {
        return Future<Void, Error> { [weak self] promise in
            guard let self = self else {
                promise(.failure(PlayerError.playerNotAvailable))
                return
            }
            
            self.playerState = .loading
            self.stateSubject.send(.loading)
            
            // For demo purposes, we'll create a mock audio player
            // In a real app, you'd load the actual audio file
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                do {
                    // Create a mock player with the song duration
                    self.player = try AVAudioPlayer(contentsOf: URL(string: "mock://\(song.url)")!)
                    self.player?.delegate = self
                    self.player?.duration = song.duration
                    self.player?.volume = self.volume
                    
                    self.currentSong = song
                    self.duration = song.duration
                    self.currentTime = 0
                    
                    self.playerState = .paused
                    self.stateSubject.send(.paused)
                    self.songSubject.send(song)
                    self.timeSubject.send(0)
                    
                    promise(.success(()))
                } catch {
                    self.playerState = .error
                    self.stateSubject.send(.error)
                    promise(.failure(PlayerError.loadFailed))
                }
            }
        }.eraseToAnyPublisher()
    }
    
    // MARK: - Private Methods
    
    private func setupAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Failed to setup audio session: \(error)")
        }
    }
    
    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self = self, let player = self.player else { return }
            self.currentTime = player.currentTime
            self.timeSubject.send(player.currentTime)
        }
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
}

// MARK: - AVAudioPlayerDelegate
extension LocalFilePlayer: AVAudioPlayerDelegate {
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        DispatchQueue.main.async {
            self.playerState = .stopped
            self.stateSubject.send(.stopped)
            self.stopTimer()
            self.currentTime = 0
            self.timeSubject.send(0)
        }
    }
    
    func audioPlayerDecodeErrorDidOccur(_ player: AVAudioPlayer, error: Error?) {
        DispatchQueue.main.async {
            self.playerState = .error
            self.stateSubject.send(.error)
        }
    }
}

// MARK: - Player Errors
enum PlayerError: Error, LocalizedError {
    case playerNotAvailable
    case playbackFailed
    case loadFailed
    case invalidSong
    
    var errorDescription: String? {
        switch self {
        case .playerNotAvailable:
            return "Player is not available"
        case .playbackFailed:
            return "Failed to start playback"
        case .loadFailed:
            return "Failed to load song"
        case .invalidSong:
            return "Invalid song data"
        }
    }
} 