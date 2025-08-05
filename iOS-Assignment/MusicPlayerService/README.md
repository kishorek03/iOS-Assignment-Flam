# Music Player Service - iOS Application

A sophisticated music player application with multiple source support, featuring TheAudioDB API integration, modern UI design, and advanced playback controls.

## 🎵 Features

### Core Functionality
- **Multi-Source Support**: Local files, Spotify mock, and TheAudioDB API
- **Advanced Playback**: Play, pause, skip, seek, and volume control
- **Queue Management**: Dynamic playlist management with drag-and-drop
- **Real-time Search**: Artist and album search via TheAudioDB API
- **State Management**: Comprehensive player state tracking
- **Audio Session Management**: Professional audio handling

### UI/UX Features
- **Glassmorphism Design**: Modern, translucent UI elements
- **Dark Theme**: Beautiful dark mode with gradient backgrounds
- **Smooth Animations**: Fluid transitions and micro-interactions
- **Responsive Layout**: Adapts to different screen sizes
- **Accessibility**: Full VoiceOver and Dynamic Type support
- **Haptic Feedback**: Tactile responses for interactions

## 🏗️ Architecture

### Design Patterns
1. **Strategy Pattern** - Different music source implementations
2. **Observer Pattern** - State notifications using Combine
3. **Singleton Pattern** - Single player instance
4. **Factory Pattern** - Player creation based on source type
5. **Repository Pattern** - TheAudioDB API service abstraction
6. **MVVM Pattern** - Clear separation of concerns

### Project Structure
```
MusicPlayer/
├── Models/
│   ├── Song.swift
│   ├── Playlist.swift
│   ├── PlayerState.swift
│   ├── SourceType.swift
│   └── TheAudioDBModels.swift
├── ViewModels/
│   ├── PlayerViewModel.swift
│   ├── NowPlayingViewModel.swift
│   └── TheAudioDBViewModel.swift
├── Views/
│   ├── PlayerView.swift
│   ├── NowPlayingView.swift
│   ├── PlaylistView.swift
│   ├── TheAudioDBView.swift
│   └── Components/
│       ├── PlayerControls.swift
│       └── ProgressBar.swift
├── Sources/
│   ├── PlayerProtocol.swift
│   ├── LocalFilePlayer.swift
│   ├── SpotifyPlayer.swift
│   └── TheAudioDBPlayer.swift
├── Services/
│   ├── AudioSessionManager.swift
│   ├── PlayerStateManager.swift
│   ├── QueueManager.swift
│   └── TheAudioDBService.swift
└── Resources/
    └── Assets.xcassets/
```

## 🛠️ Technologies Used

- **Swift 5.0+**
- **SwiftUI** - Modern declarative UI framework
- **Combine** - Reactive programming framework
- **AVFoundation** - Audio playback and session management
- **URLSession** - Network requests for API integration
- **Core Data** - Local data persistence (planned)

## 🎵 Music Sources

### Local Files
- Direct file system access
- Multiple audio format support
- Local metadata management

### Spotify Mock
- Simulated Spotify integration
- Realistic API responses
- Testing environment

### TheAudioDB API
- Real music database integration
- Artist search and discovery
- Album and track metadata
- Rich music information

## 📱 Screenshots

### Main Player
- Source type selector
- Library, playlists, and queue tabs
- TheAudioDB integration tab

### Now Playing
- Full-screen player view
- Album artwork display
- Advanced controls

### TheAudioDB Search
- Artist search interface
- Album browsing
- Track listing

## 🚀 Getting Started

### Prerequisites
- Xcode 14.0+
- iOS 14.0+
- Swift 5.0+

### Installation
1. Clone the repository
2. Open `MusicPlayer.xcodeproj` in Xcode
3. Build and run on simulator or device

### Configuration
The app includes multiple music sources:
1. **Local Files**: Add audio files to the Resources folder
2. **Spotify Mock**: Uses simulated data for testing
3. **TheAudioDB**: Uses demo API key (1) for testing

## 📊 Data Models

### Song
```swift
struct Song: Identifiable, Codable, Equatable {
    let id: String
    let title: String
    let artist: String
    let album: String
    let duration: TimeInterval
    let artworkURL: String?
    let sourceType: SourceType
    let url: String
}
```

### PlayerState
```swift
enum PlayerState {
    case stopped
    case playing
    case paused
    case loading
    case ready
    case finished
    case error
}
```

### TheAudioDB Models
- `Artist`: Artist information and metadata
- `Album`: Album details and artwork
- `Track`: Track information and lyrics

## 🔄 State Management

### PlayerViewModel
- Central player state management
- Source type switching
- Queue management
- Song selection

### NowPlayingViewModel
- Current song display
- Playback progress
- Control interactions

### TheAudioDBViewModel
- Artist search and browsing
- Album and track management
- API integration

## 🌐 API Integration

### TheAudioDB API
**Base URL**: `https://www.theaudiodb.com/api/v1/json/{APIKEY}/`

**Key Features**:
- Artist search and discovery
- Album browsing by artist
- Track listing with metadata
- Artist biographies and images
- Album artwork and descriptions

**Endpoints**:
- `search.php?s={artist_name}` - Search for artists
- `album.php?i={artist_id}` - Get artist albums
- `track.php?m={album_id}` - Get album tracks
- `artist.php?i={artist_id}` - Get artist details
- `album.php?i={album_id}` - Get album details
- `track.php?i={track_id}` - Get track details
- `mostloved.php` - Get popular artists

## 🎛️ Audio Management

### AudioSessionManager
- Professional audio session setup
- Background playback support
- Interruption handling
- Route change management

### PlayerStateManager
- Comprehensive state tracking
- State transitions
- Error handling
- Recovery mechanisms

### QueueManager
- Dynamic playlist management
- Shuffle and repeat modes
- Queue manipulation
- History tracking

## 🎨 UI Components

### PlayerControls
- Play/pause button with animations
- Skip forward/backward
- Volume control
- Shuffle and repeat toggles

### ProgressBar
- Interactive seek bar
- Time display
- Buffer indication
- Smooth animations

### Custom Views
- Glassmorphism cards
- Gradient backgrounds
- Animated transitions
- Custom buttons

## 🧪 Testing

### Unit Tests
- ViewModel logic testing
- Player state management
- API integration testing
- Queue management

### UI Tests
- User interaction testing
- Accessibility testing
- Performance testing
- Cross-device compatibility

## 📈 Performance

### Optimizations
- Lazy loading of album artwork
- Efficient audio buffering
- Memory management
- Background processing

### Monitoring
- Audio performance
- Network efficiency
- Memory usage
- Battery optimization

## 🔒 Security

### Data Protection
- Secure API requests
- Input validation
- Error handling
- Privacy compliance

### Audio Security
- Secure audio session
- Background audio handling
- Interruption management

## 🚀 Deployment

### App Store Preparation
- App icons and screenshots
- App metadata
- Privacy policy
- Audio usage descriptions

### Release Process
- Version management
- Build automation
- Testing procedures
- Distribution

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- TheAudioDB for the music database API
- Apple for AVFoundation and SwiftUI
- Spotify for inspiration (mock implementation)

## 📞 Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the documentation

## 🔮 Future Enhancements

### Planned Features
- **Core Data Integration**: Local caching and offline support
- **Spotify SDK Integration**: Real Spotify API integration
- **Apple Music Integration**: Native Apple Music support
- **Equalizer**: Audio equalizer with presets
- **Crossfade**: Smooth track transitions
- **Lyrics Display**: Synchronized lyrics support
- **Social Features**: Share playlists and tracks
- **Cloud Sync**: iCloud playlist synchronization

### Technical Improvements
- **Performance Optimization**: Enhanced memory management
- **Accessibility**: Improved VoiceOver support
- **Testing**: Comprehensive test coverage
- **Documentation**: API documentation
- **CI/CD**: Automated testing and deployment

---

**Built with ❤️ using SwiftUI, Combine, and AVFoundation** 