import Foundation
import Combine
import SwiftUI

class NowPlayingViewModel: ObservableObject {
    @Published var currentSong: Song?
    @Published var playerState: PlayerState = .stopped
    @Published var progress: Double = 0
    @Published var isExpanded = false
    @Published var showFullPlayer = false
    
    private let playerManager = PlayerStateManager.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        setupBindings()
    }
    
    private func setupBindings() {
        playerManager.$currentSong
            .receive(on: DispatchQueue.main)
            .assign(to: \.currentSong, on: self)
            .store(in: &cancellables)
        
        playerManager.$playerState
            .receive(on: DispatchQueue.main)
            .assign(to: \.playerState, on: self)
            .store(in: &cancellables)
        
        // Calculate progress from current time and duration
        Publishers.CombineLatest(playerManager.$currentTime, playerManager.$duration)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] currentTime, duration in
                guard duration > 0 else { return }
                self?.progress = currentTime / duration
            }
            .store(in: &cancellables)
    }
    
    // MARK: - Public Methods
    
    func togglePlayPause() {
        switch playerState {
        case .playing:
            playerManager.pause()
        case .paused, .stopped:
            playerManager.play()
        default:
            break
        }
    }
    
    func playNext() {
        playerManager.playNext()
    }
    
    func playPrevious() {
        playerManager.playPrevious()
    }
    
    func expandPlayer() {
        showFullPlayer = true
    }
    
    // MARK: - Computed Properties
    
    var isPlaying: Bool {
        return playerState == .playing
    }
    
    var hasCurrentSong: Bool {
        return currentSong != nil
    }
    
    var displayTitle: String {
        return currentSong?.displayTitle ?? "No Song Playing"
    }
    
    var displayArtist: String {
        return currentSong?.displayArtist ?? "Unknown Artist"
    }
    
    var playPauseIcon: String {
        switch playerState {
        case .playing:
            return "pause.fill"
        case .paused, .stopped:
            return "play.fill"
        case .loading:
            return "clock.fill"
        case .error:
            return "exclamationmark.triangle.fill"
        }
    }
    
    var playPauseColor: Color {
        switch playerState {
        case .playing:
            return .green
        case .paused, .stopped:
            return .white
        case .loading:
            return .blue
        case .error:
            return .red
        }
    }
} 