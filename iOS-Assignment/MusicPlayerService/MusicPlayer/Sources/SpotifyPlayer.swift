import Foundation
import Combine

class SpotifyPlayer: PlayerProtocol {
    @Published var currentSong: Song?
    @Published var playerState: PlayerState = .stopped
    @Published var currentTime: TimeInterval = 0
    @Published var duration: TimeInterval = 0
    @Published var volume: Float = 1.0
    
    private var timer: Timer?
    private let stateSubject = PassthroughSubject<PlayerState, Never>()
    private let timeSubject = PassthroughSubject<TimeInterval, Never>()
    private let songSubject = PassthroughSubject<Song?, Never>()
    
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
            
            // Simulate Spotify API call
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.playerState = .playing
                self.stateSubject.send(.playing)
                self.startTimer()
                promise(.success(()))
            }
        }.eraseToAnyPublisher()
    }
    
    func pause() -> AnyPublisher<Void, Error> {
        return Future<Void, Error> { [weak self] promise in
            guard let self = self else {
                promise(.failure(PlayerError.playerNotAvailable))
                return
            }
            
            // Simulate Spotify API call
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                self.playerState = .paused
                self.stateSubject.send(.paused)
                self.stopTimer()
                promise(.success(()))
            }
        }.eraseToAnyPublisher()
    }
    
    func stop() -> AnyPublisher<Void, Error> {
        return Future<Void, Error> { [weak self] promise in
            guard let self = self else {
                promise(.failure(PlayerError.playerNotAvailable))
                return
            }
            
            // Simulate Spotify API call
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                self.playerState = .stopped
                self.stateSubject.send(.stopped)
                self.stopTimer()
                self.currentTime = 0
                self.timeSubject.send(0)
                promise(.success(()))
            }
        }.eraseToAnyPublisher()
    }
    
    func seek(to time: TimeInterval) -> AnyPublisher<Void, Error> {
        return Future<Void, Error> { [weak self] promise in
            guard let self = self else {
                promise(.failure(PlayerError.playerNotAvailable))
                return
            }
            
            // Simulate Spotify API call
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                self.currentTime = time
                self.timeSubject.send(time)
                promise(.success(()))
            }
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
            
            // Simulate Spotify API call to load track
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                // Simulate network delay for streaming service
                self.currentSong = song
                self.duration = song.duration
                self.currentTime = 0
                
                self.playerState = .paused
                self.stateSubject.send(.paused)
                self.songSubject.send(song)
                self.timeSubject.send(0)
                
                promise(.success(()))
            }
        }.eraseToAnyPublisher()
    }
    
    // MARK: - Private Methods
    
    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            
            if self.currentTime < self.duration {
                self.currentTime += 0.1
                self.timeSubject.send(self.currentTime)
            } else {
                // Song finished
                self.playerState = .stopped
                self.stateSubject.send(.stopped)
                self.stopTimer()
                self.currentTime = 0
                self.timeSubject.send(0)
            }
        }
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
} 