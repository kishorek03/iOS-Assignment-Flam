# iOS Assignment - Complete Setup Guide

This guide will help you set up and run both the Music Player Service and Social Media Feed applications.

## 📋 Prerequisites

### System Requirements
- **macOS**: 12.0 (Monterey) or later
- **Xcode**: 14.0 or later
- **iOS**: 14.0 or later (for deployment)
- **Swift**: 5.0 or later

### Development Tools
- Xcode (latest version recommended)
- iOS Simulator or physical iOS device
- Git for version control

## 🚀 Quick Start

### 1. Clone the Repository
```bash
git clone <repository-url>
cd iOS-Assignment
```

### 2. Open Projects in Xcode
```bash
# Open Music Player Service
open MusicPlayerService/MusicPlayer.xcodeproj

# Open Social Media Feed
open SocialMediaFeed/SocialFeed.xcodeproj
```

### 3. Build and Run
1. Select your target device (simulator or physical device)
2. Press `Cmd + R` to build and run
3. Both applications should launch successfully

## 🎵 Music Player Service Setup

### Project Structure
```
MusicPlayerService/
├── MusicPlayer.xcodeproj
├── MusicPlayer/
│   ├── Models/
│   ├── ViewModels/
│   ├── Views/
│   ├── Sources/
│   ├── Services/
│   └── Resources/
└── README.md
```

### Features to Test
1. **Source Type Switching**: Toggle between Local, Spotify, and TheAudioDB
2. **TheAudioDB Integration**: Search for artists and browse albums
3. **Playback Controls**: Play, pause, skip, and seek
4. **Queue Management**: Add/remove songs from queue
5. **Now Playing View**: Full-screen player interface

### Testing TheAudioDB API
1. Navigate to the "TheAudioDB" tab
2. Search for popular artists like "Queen", "The Beatles", "Led Zeppelin"
3. Browse albums and tracks
4. Test the mock playback functionality

### Sample Data
The app includes comprehensive sample data:
- 10 sample songs with realistic metadata
- 4 sample playlists
- TheAudioDB sample artists, albums, and tracks

## 📱 Social Media Feed Setup

### Project Structure
```
SocialMediaFeed/
├── SocialFeed.xcodeproj
├── SocialFeed/
│   ├── Models/
│   ├── ViewModels/
│   ├── Views/
│   ├── Networking/
│   └── Resources/
└── README.md
```

### Features to Test
1. **Infinite Scrolling**: Scroll through the feed
2. **Pull-to-Refresh**: Pull down to refresh content
3. **Post Interactions**: Like, comment, and share posts
4. **Media Display**: View images and videos
5. **User Profiles**: Navigate to user profiles
6. **Search**: Search for users and content

### Sample Data
The app includes realistic social media data:
- 5 sample users with profiles
- 8 sample posts with media
- Comments and interactions
- Realistic timestamps and engagement metrics

## 🔧 Configuration

### TheAudioDB API Configuration
The Music Player uses TheAudioDB API with a demo key:
- **API Key**: `1` (demo key for testing)
- **Base URL**: `https://www.theaudiodb.com/api/v1/json/1/`
- **Rate Limits**: Demo key has limited requests per hour

### Network Configuration
Both apps are configured for:
- HTTP/HTTPS requests
- Image loading and caching
- Error handling and retry logic

### Mock Data Configuration
- **Music Player**: Uses local sample data and mock Spotify
- **Social Feed**: Uses comprehensive mock social media data
- **Images**: Uses Unsplash URLs for realistic content

## 🧪 Testing

### Unit Tests
Both projects include unit tests for:
- ViewModels
- Data models
- Service layers
- API integration

### UI Tests
Test user interactions:
- Navigation flows
- User interactions
- Accessibility features
- Performance

### Manual Testing Checklist

#### Music Player
- [ ] Source type switching works
- [ ] TheAudioDB search returns results
- [ ] Playback controls respond correctly
- [ ] Queue management functions properly
- [ ] Now playing view displays correctly
- [ ] Error handling works for network issues

#### Social Media Feed
- [ ] Feed loads and scrolls smoothly
- [ ] Pull-to-refresh works
- [ ] Post interactions function correctly
- [ ] Media displays properly
- [ ] User profiles are accessible
- [ ] Search functionality works

## 🐛 Troubleshooting

### Common Issues

#### Build Errors
1. **Swift Version**: Ensure Xcode is using Swift 5.0+
2. **iOS Target**: Set minimum deployment target to iOS 14.0+
3. **Dependencies**: All dependencies are included in the project

#### Runtime Issues
1. **Network Errors**: Check internet connection
2. **API Limits**: TheAudioDB demo key has rate limits
3. **Simulator Issues**: Try different simulator devices

#### Performance Issues
1. **Memory**: Both apps are optimized for memory usage
2. **Network**: Images are cached for better performance
3. **UI**: Smooth animations and transitions

### Debug Mode
Enable debug logging:
1. Open Xcode console
2. Look for debug messages
3. Check network requests
4. Monitor memory usage

## 📱 Deployment

### App Store Preparation
1. **App Icons**: Add app icons to Assets.xcassets
2. **Screenshots**: Create screenshots for different devices
3. **Metadata**: Update app metadata and descriptions
4. **Privacy**: Add privacy policy and usage descriptions

### Production Configuration
1. **API Keys**: Replace demo keys with production keys
2. **Endpoints**: Update API endpoints for production
3. **Analytics**: Add analytics and crash reporting
4. **Security**: Implement proper security measures

## 🔄 Updates and Maintenance

### Regular Maintenance
1. **Dependencies**: Keep Swift and Xcode updated
2. **APIs**: Monitor API changes and updates
3. **Security**: Regular security updates
4. **Performance**: Monitor and optimize performance

### Feature Updates
1. **New Features**: Add new functionality
2. **Bug Fixes**: Address reported issues
3. **UI Improvements**: Enhance user experience
4. **Performance**: Optimize for better performance

## 📞 Support

### Getting Help
1. **Documentation**: Check README files for detailed information
2. **Issues**: Create issues in the repository
3. **Community**: Reach out to the development team
4. **Resources**: Use Apple's developer documentation

### Contributing
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License. See the LICENSE file for details.

---

**Happy Coding! 🚀**

For more information, check the individual README files for each application:
- [Music Player Service README](MusicPlayerService/README.md)
- [Social Media Feed README](SocialMediaFeed/README.md) 