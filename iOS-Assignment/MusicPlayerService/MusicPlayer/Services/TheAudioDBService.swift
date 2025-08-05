import Foundation
import Combine

// MARK: - TheAudioDB API Service
class TheAudioDBService: ObservableObject {
    private let baseURL = "https://www.theaudiodb.com/api/v1/json"
    private let apiKey = "1" // Demo key for testing
    
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Artist Search
    func searchArtist(name: String) async throws -> [Artist] {
        let encodedName = name.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? name
        let urlString = "\(baseURL)/\(apiKey)/search.php?s=\(encodedName)"
        
        guard let url = URL(string: urlString) else {
            throw TheAudioDBError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw TheAudioDBError.networkError
        }
        
        let artistResponse = try JSONDecoder().decode(ArtistResponse.self, from: data)
        return artistResponse.artists ?? []
    }
    
    // MARK: - Get Artist Albums
    func fetchAlbums(artistId: String) async throws -> [Album] {
        let urlString = "\(baseURL)/\(apiKey)/album.php?i=\(artistId)"
        
        guard let url = URL(string: urlString) else {
            throw TheAudioDBError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw TheAudioDBError.networkError
        }
        
        let albumResponse = try JSONDecoder().decode(AlbumResponse.self, from: data)
        return albumResponse.album ?? []
    }
    
    // MARK: - Get Album Tracks
    func fetchTracks(albumId: String) async throws -> [Track] {
        let urlString = "\(baseURL)/\(apiKey)/track.php?m=\(albumId)"
        
        guard let url = URL(string: urlString) else {
            throw TheAudioDBError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw TheAudioDBError.networkError
        }
        
        let trackResponse = try JSONDecoder().decode(TrackResponse.self, from: data)
        return trackResponse.track ?? []
    }
    
    // MARK: - Get Artist Details
    func fetchArtistDetails(artistId: String) async throws -> Artist? {
        let urlString = "\(baseURL)/\(apiKey)/artist.php?i=\(artistId)"
        
        guard let url = URL(string: urlString) else {
            throw TheAudioDBError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw TheAudioDBError.networkError
        }
        
        let artistResponse = try JSONDecoder().decode(ArtistResponse.self, from: data)
        return artistResponse.artists?.first
    }
    
    // MARK: - Get Album Details
    func fetchAlbumDetails(albumId: String) async throws -> Album? {
        let urlString = "\(baseURL)/\(apiKey)/album.php?i=\(albumId)"
        
        guard let url = URL(string: urlString) else {
            throw TheAudioDBError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw TheAudioDBError.networkError
        }
        
        let albumResponse = try JSONDecoder().decode(AlbumResponse.self, from: data)
        return albumResponse.album?.first
    }
    
    // MARK: - Get Track Details
    func fetchTrackDetails(trackId: String) async throws -> Track? {
        let urlString = "\(baseURL)/\(apiKey)/track.php?i=\(trackId)"
        
        guard let url = URL(string: urlString) else {
            throw TheAudioDBError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw TheAudioDBError.networkError
        }
        
        let trackResponse = try JSONDecoder().decode(TrackResponse.self, from: data)
        return trackResponse.track?.first
    }
    
    // MARK: - Search Tracks
    func searchTracks(query: String) async throws -> [Track] {
        let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
        let urlString = "\(baseURL)/\(apiKey)/search.php?s=\(encodedQuery)"
        
        guard let url = URL(string: urlString) else {
            throw TheAudioDBError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw TheAudioDBError.networkError
        }
        
        let trackResponse = try JSONDecoder().decode(TrackResponse.self, from: data)
        return trackResponse.track ?? []
    }
    
    // MARK: - Popular Artists
    func fetchPopularArtists() async throws -> [Artist] {
        let urlString = "\(baseURL)/\(apiKey)/mostloved.php?format=json"
        
        guard let url = URL(string: urlString) else {
            throw TheAudioDBError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw TheAudioDBError.networkError
        }
        
        let artistResponse = try JSONDecoder().decode(ArtistResponse.self, from: data)
        return artistResponse.artists ?? []
    }
}

// MARK: - TheAudioDB Errors
enum TheAudioDBError: Error, LocalizedError {
    case invalidURL
    case networkError
    case decodingError
    case noData
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .networkError:
            return "Network error occurred"
        case .decodingError:
            return "Failed to decode response"
        case .noData:
            return "No data received"
        }
    }
} 