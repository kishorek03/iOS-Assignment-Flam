# iOS Assignment - Music Player & Social Media Feed

This project demonstrates advanced iOS development concepts including design patterns, MVVM architecture, and modern UI implementation.

## Project Structure

### Music Player Service
A flexible music player that supports multiple sources (local files, Spotify) with a unified interface.

**Key Features:**
- Multiple music sources (Local files, Spotify mock, TheAudioDB API)
- Playback controls (play, pause, skip, previous)
- Queue management
- State notifications using Combine
- Single player instance with proper audio session management
- Modern glassmorphism UI inspired by Apple Music
- Real-time artist search and album browsing via TheAudioDB

**Architecture:** MVVM + Combine

### Social Media Feed
A Twitter-like social media feed application with modern UI and offline functionality.

**Key Features:**
- MVVM architecture with Combine
- Pull-to-refresh and infinite scrolling
- Reusable feed components
- Multiple post types (text, image, video preview)
- Offline functionality with Core Data
- Modern card-based UI

**Architecture:** MVVM + Combine

## Design Patterns Implemented

### Music Player Service
1. **Strategy Pattern** - Different music source implementations (Local, Spotify, TheAudioDB)
2. **Observer Pattern** - State notifications using Combine
3. **Singleton Pattern** - Single player instance
4. **Factory Pattern** - Player creation based on source type
5. **Repository Pattern** - TheAudioDB API service abstraction

### Social Media Feed
1. **MVVM Pattern** - Clear separation of concerns
2. **Repository Pattern** - Data access abstraction
3. **Observer Pattern** - Reactive UI updates
4. **Factory Pattern** - Feed item creation

## Technologies Used
- Swift 5.0+
- SwiftUI
- Combine
- Core Data
- AVFoundation
- URLSession

## Setup Instructions
1. Open the respective Xcode project files
2. Build and run on iOS 14.0+ simulator or device
3. For Music Player: Add sample music files to the Resources folder
4. For Social Feed: The app uses mock data and external APIs

### TheAudioDB Integration
The music player now includes a dedicated TheAudioDB tab that allows users to:
- Search for artists using the search bar
- Browse artist albums and track listings
- View artist information and album artwork
- Play tracks (mock playback for demo purposes)

**Note:** TheAudioDB API provides metadata only. For actual audio playback, integrate with a music streaming service like Spotify, Apple Music, or YouTube Music.

## API Integration

### Music Player APIs
- **Mock Spotify API:** Simulated Spotify integration for testing
- **TheAudioDB API:** Real music database integration with artist search, album browsing, and track information

#### TheAudioDB API Integration
**Base URL:** `https://www.theaudiodb.com/api/v1/json/{APIKEY}/`

**API Key:** Demo key `1` for testing

**Key Features:**
- Artist search and discovery
- Album browsing by artist
- Track listing with metadata
- Artist biographies and images
- Album artwork and descriptions
- Track details including lyrics and music videos

**Endpoints Implemented:**
- `search.php?s={artist_name}` - Search for artists
- `album.php?i={artist_id}` - Get artist albums
- `track.php?m={album_id}` - Get album tracks
- `artist.php?i={artist_id}` - Get artist details
- `album.php?i={album_id}` - Get album details
- `track.php?i={track_id}` - Get track details
- `mostloved.php` - Get popular artists

**Usage Example:**
```swift
// Search for artists
let artists = try await audioDBService.searchArtist(name: "Queen")

// Get artist albums
let albums = try await audioDBService.fetchAlbums(artistId: "111")

// Get album tracks
let tracks = try await audioDBService.fetchTracks(albumId: "123")
```

### Social Feed APIs
- **Mock social media API:** Realistic data simulation for testing

## Testing
Both projects include unit tests for ViewModels and service layers, demonstrating testability without UI dependencies.

## 🚀 Quick Start

### Prerequisites
- Xcode 14.0+
- iOS 14.0+
- Swift 5.0+

### Installation
1. Clone the repository
2. Open the respective Xcode project files:
   - `MusicPlayerService/MusicPlayer.xcodeproj`
   - `SocialMediaFeed/SocialFeed.xcodeproj`
3. Build and run on iOS simulator or device

### Sample Data
Both applications include comprehensive sample data for testing:
- **Music Player**: 10 sample songs, 4 playlists, TheAudioDB sample data
- **Social Feed**: 5 users, 8 posts, comments, and interactions

## 📱 Screenshots & Demo

### Music Player Service
- **Main Interface**: Source type selector with tabs for Library, Playlists, TheAudioDB, and Queue
- **TheAudioDB Integration**: Artist search, album browsing, and track listing
- **Now Playing**: Full-screen player with advanced controls
- **Queue Management**: Dynamic playlist management

### Social Media Feed
- **Main Feed**: Infinite scrolling with pull-to-refresh
- **Post Interactions**: Like, comment, share functionality
- **Media Display**: Images and videos with gallery support
- **User Profiles**: Detailed user information and posts

## 🏗️ Architecture Overview

### Design Patterns Implemented
- **MVVM**: Clear separation of concerns
- **Strategy Pattern**: Multiple music source implementations
- **Observer Pattern**: Reactive UI updates with Combine
- **Factory Pattern**: Dynamic object creation
- **Repository Pattern**: Data access abstraction
- **Singleton Pattern**: Shared services

### Technology Stack
- **Swift 5.0+**: Modern Swift programming
- **SwiftUI**: Declarative UI framework
- **Combine**: Reactive programming
- **AVFoundation**: Audio playback and management
- **URLSession**: Network requests
- **Core Data**: Local data persistence (planned)

## 🔧 Configuration

### TheAudioDB API
- **Base URL**: `https://www.theaudiodb.com/api/v1/json/{APIKEY}/`
- **Demo Key**: `1` (for testing)
- **Features**: Artist search, album browsing, track metadata

### Network Configuration
- HTTP/HTTPS support
- Image caching and loading
- Error handling and retry logic
- Mock data for offline testing

## 📊 Performance & Optimization

### Memory Management
- Efficient image loading and caching
- Lazy loading for large datasets
- Background processing for heavy operations

### UI Performance
- Smooth animations and transitions
- Responsive layout design
- Accessibility support

## 🧪 Testing Strategy

### Unit Tests
- ViewModel logic testing
- Service layer validation
- Data model verification
- API integration testing

### UI Tests
- User interaction testing
- Navigation flow validation
- Accessibility testing
- Cross-device compatibility

### Manual Testing
- Feature functionality verification
- Performance testing
- Error scenario testing
- User experience validation

## 🔒 Security & Privacy

### Data Protection
- Secure network requests
- Input validation
- Error handling
- Privacy compliance

### API Security
- Secure API key management
- Request/response validation
- Rate limiting handling

## 🚀 Deployment

### App Store Preparation
- App icons and screenshots
- Metadata and descriptions
- Privacy policy integration
- Usage descriptions

### Production Configuration
- API key management
- Analytics integration
- Crash reporting
- Performance monitoring

## 📈 Future Enhancements

### Music Player Service
- **Core Data Integration**: Local caching and offline support
- **Spotify SDK**: Real Spotify API integration
- **Apple Music**: Native Apple Music support
- **Equalizer**: Audio equalizer with presets
- **Crossfade**: Smooth track transitions
- **Lyrics Display**: Synchronized lyrics support

### Social Media Feed
- **Real-time Updates**: Live feed updates
- **Push Notifications**: User engagement notifications
- **Video Support**: Enhanced video playback
- **Stories Feature**: Instagram-like stories
- **Direct Messaging**: User-to-user messaging
- **Advanced Search**: Content and user search

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- **TheAudioDB**: For the comprehensive music database API
- **Apple**: For SwiftUI, Combine, and AVFoundation
- **Unsplash**: For beautiful sample images
- **SwiftUI Community**: For inspiration and best practices

## 📞 Support

For support and questions:
- Create an issue in the repository
- Check the documentation
- Review the setup guide

---

**Built with ❤️ using SwiftUI, Combine, and modern iOS development practices**

For detailed setup instructions, see [SETUP.md](SETUP.md) 