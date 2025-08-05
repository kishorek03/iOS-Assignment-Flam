import Foundation
import Combine
import AVFoundation

// MARK: - Player Protocol (Strategy Pattern)
protocol PlayerProtocol: ObservableObject {
    var currentSong: Song? { get }
    var playerState: PlayerState { get }
    var currentTime: TimeInterval { get }
    var duration: TimeInterval { get }
    var volume: Float { get set }
    
    // Playback controls
    func play() -> AnyPublisher<Void, Error>
    func pause() -> AnyPublisher<Void, Error>
    func stop() -> AnyPublisher<Void, Error>
    func seek(to time: TimeInterval) -> AnyPublisher<Void, Error>
    func load(song: Song) -> AnyPublisher<Void, Error>
    
    // State publishers
    var statePublisher: AnyPublisher<PlayerState, Never> { get }
    var timePublisher: AnyPublisher<TimeInterval, Never> { get }
    var songPublisher: AnyPublisher<Song?, Never> { get }
}

// MARK: - Player Factory
class PlayerFactory {
    static func createPlayer(for sourceType: SourceType) -> PlayerProtocol {
        switch sourceType {
        case .local:
            return LocalFilePlayer()
        case .spotify:
            return SpotifyPlayer()
        case .audioDB:
            return TheAudioDBPlayer()
        }
    }
} 