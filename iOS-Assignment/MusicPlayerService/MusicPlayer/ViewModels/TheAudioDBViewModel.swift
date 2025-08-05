import Foundation
import Combine

// MARK: - TheAudioDB ViewModel
class TheAudioDBViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var artists: [Artist] = []
    @Published var albums: [Album] = []
    @Published var tracks: [Track] = []
    @Published var selectedArtist: Artist?
    @Published var selectedAlbum: Album?
    @Published var searchQuery = ""
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    // MARK: - Private Properties
    private let audioDBService = TheAudioDBService()
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Search Artists
    func searchArtists() {
        guard !searchQuery.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            artists = []
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                let results = try await audioDBService.searchArtist(name: searchQuery)
                await MainActor.run {
                    self.artists = results
                    self.isLoading = false
                }
            } catch {
                await MainActor.run {
                    self.errorMessage = error.localizedDescription
                    self.isLoading = false
                }
            }
        }
    }
    
    // MARK: - Fetch Artist Albums
    func fetchAlbums(for artist: Artist) {
        isLoading = true
        errorMessage = nil
        selectedArtist = artist
        
        Task {
            do {
                let results = try await audioDBService.fetchAlbums(artistId: artist.idArtist)
                await MainActor.run {
                    self.albums = results
                    self.isLoading = false
                }
            } catch {
                await MainActor.run {
                    self.errorMessage = error.localizedDescription
                    self.isLoading = false
                }
            }
        }
    }
    
    // MARK: - Fetch Album Tracks
    func fetchTracks(for album: Album) {
        isLoading = true
        errorMessage = nil
        selectedAlbum = album
        
        Task {
            do {
                let results = try await audioDBService.fetchTracks(albumId: album.idAlbum)
                await MainActor.run {
                    self.tracks = results
                    self.isLoading = false
                }
            } catch {
                await MainActor.run {
                    self.errorMessage = error.localizedDescription
                    self.isLoading = false
                }
            }
        }
    }
    
    // MARK: - Convert Track to Song
    func convertTrackToSong(_ track: Track) -> Song {
        return Song(
            id: track.idTrack,
            title: track.displayName,
            artist: track.displayArtist,
            album: track.displayAlbum,
            duration: track.duration,
            artworkURL: track.thumbnailURL,
            sourceType: .audioDB,
            url: track.musicVideoURL ?? ""
        )
    }
    
    // MARK: - Load Popular Artists
    func loadPopularArtists() {
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                let results = try await audioDBService.fetchPopularArtists()
                await MainActor.run {
                    self.artists = results
                    self.isLoading = false
                }
            } catch {
                await MainActor.run {
                    self.errorMessage = error.localizedDescription
                    self.isLoading = false
                }
            }
        }
    }
    
    // MARK: - Clear Results
    func clearResults() {
        artists = []
        albums = []
        tracks = []
        selectedArtist = nil
        selectedAlbum = nil
        searchQuery = ""
        errorMessage = nil
    }
    
    // MARK: - Search with Debounce
    func setupSearchDebounce() {
        $searchQuery
            .debounce(for: .milliseconds(500), scheduler: DispatchQueue.main)
            .sink { [weak self] query in
                if !query.isEmpty {
                    self?.searchArtists()
                } else {
                    self?.artists = []
                }
            }
            .store(in: &cancellables)
    }
} 