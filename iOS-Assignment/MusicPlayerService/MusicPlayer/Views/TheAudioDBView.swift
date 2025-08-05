import SwiftUI

// MARK: - TheAudioDB View
struct TheAudioDBView: View {
    @StateObject private var viewModel = TheAudioDBViewModel()
    @ObservedObject var playerViewModel: PlayerViewModel
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Search Bar
                searchBar
                
                // Content
                if viewModel.isLoading {
                    loadingView
                } else if let errorMessage = viewModel.errorMessage {
                    errorView(message: errorMessage)
                } else {
                    contentView
                }
            }
            .navigationTitle("TheAudioDB")
            .navigationBarTitleDisplayMode(.large)
            .onAppear {
                viewModel.setupSearchDebounce()
                if viewModel.artists.isEmpty {
                    viewModel.loadPopularArtists()
                }
            }
        }
    }
    
    // MARK: - Search Bar
    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.secondary)
            
            TextField("Search artists...", text: $viewModel.searchQuery)
                .textFieldStyle(PlainTextFieldStyle())
            
            if !viewModel.searchQuery.isEmpty {
                Button("Clear") {
                    viewModel.clearResults()
                }
                .foregroundColor(.blue)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(10)
        .padding(.horizontal)
    }
    
    // MARK: - Loading View
    private var loadingView: some View {
        VStack {
            ProgressView()
                .scaleEffect(1.5)
            Text("Loading...")
                .foregroundColor(.secondary)
                .padding(.top)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // MARK: - Error View
    private func errorView(message: String) -> some View {
        VStack {
            Image(systemName: "exclamationmark.triangle")
                .font(.largeTitle)
                .foregroundColor(.orange)
            
            Text("Error")
                .font(.headline)
                .padding(.top)
            
            Text(message)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Button("Retry") {
                if viewModel.selectedArtist != nil {
                    viewModel.fetchAlbums(for: viewModel.selectedArtist!)
                } else if viewModel.selectedAlbum != nil {
                    viewModel.fetchTracks(for: viewModel.selectedAlbum!)
                } else {
                    viewModel.searchArtists()
                }
            }
            .padding(.top)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // MARK: - Content View
    private var contentView: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                if !viewModel.artists.isEmpty {
                    artistsSection
                }
                
                if !viewModel.albums.isEmpty {
                    albumsSection
                }
                
                if !viewModel.tracks.isEmpty {
                    tracksSection
                }
            }
            .padding()
        }
    }
    
    // MARK: - Artists Section
    private var artistsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Artists")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Spacer()
                
                if viewModel.selectedArtist != nil {
                    Button("Back") {
                        viewModel.selectedArtist = nil
                        viewModel.albums = []
                        viewModel.tracks = []
                    }
                    .foregroundColor(.blue)
                }
            }
            
            LazyVStack(spacing: 8) {
                ForEach(viewModel.artists) { artist in
                    ArtistRowView(artist: artist) {
                        viewModel.fetchAlbums(for: artist)
                    }
                }
            }
        }
    }
    
    // MARK: - Albums Section
    private var albumsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Albums")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Spacer()
                
                if viewModel.selectedAlbum != nil {
                    Button("Back") {
                        viewModel.selectedAlbum = nil
                        viewModel.tracks = []
                    }
                    .foregroundColor(.blue)
                }
            }
            
            LazyVStack(spacing: 8) {
                ForEach(viewModel.albums) { album in
                    AlbumRowView(album: album) {
                        viewModel.fetchTracks(for: album)
                    }
                }
            }
        }
    }
    
    // MARK: - Tracks Section
    private var tracksSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Tracks")
                .font(.title2)
                .fontWeight(.bold)
            
            LazyVStack(spacing: 8) {
                ForEach(viewModel.tracks) { track in
                    TrackRowView(track: track) {
                        let song = viewModel.convertTrackToSong(track)
                        playerViewModel.loadSong(song)
                    }
                }
            }
        }
    }
}

// MARK: - Artist Row View
struct ArtistRowView: View {
    let artist: Artist
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                if let thumbnailURL = artist.thumbnailURL,
                   let url = URL(string: thumbnailURL) {
                    AsyncImage(url: url) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    } placeholder: {
                        Image(systemName: "person.circle.fill")
                            .foregroundColor(.gray)
                    }
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())
                } else {
                    Image(systemName: "person.circle.fill")
                        .font(.title)
                        .foregroundColor(.gray)
                        .frame(width: 50, height: 50)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(artist.displayName)
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    if let genre = artist.strGenre, !genre.isEmpty {
                        Text(genre)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.secondary)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(10)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Album Row View
struct AlbumRowView: View {
    let album: Album
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                if let thumbnailURL = album.thumbnailURL,
                   let url = URL(string: thumbnailURL) {
                    AsyncImage(url: url) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    } placeholder: {
                        Image(systemName: "music.note")
                            .foregroundColor(.gray)
                    }
                    .frame(width: 50, height: 50)
                    .cornerRadius(8)
                } else {
                    Image(systemName: "music.note")
                        .font(.title)
                        .foregroundColor(.gray)
                        .frame(width: 50, height: 50)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(album.displayName)
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text(album.displayArtist)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    if let year = album.yearReleased {
                        Text("\(year)")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.secondary)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(10)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Track Row View
struct TrackRowView: View {
    let track: Track
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(track.displayName)
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text(track.displayArtist)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    if let trackNumber = track.trackNumber {
                        Text("Track \(trackNumber)")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
                
                Text(track.formattedDuration)
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Image(systemName: "play.circle.fill")
                    .foregroundColor(.blue)
                    .font(.title2)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(10)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Track Duration Extension
extension Track {
    var formattedDuration: String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

#Preview {
    TheAudioDBView(playerViewModel: PlayerViewModel())
} 