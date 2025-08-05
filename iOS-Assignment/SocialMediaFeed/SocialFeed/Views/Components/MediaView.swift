import SwiftUI

struct MediaView: View {
    let mediaURLs: [String]
    let mediaType: Post.MediaType
    
    var body: some View {
        switch mediaType {
        case .image:
            imageView
        case .video:
            videoView
        case .gif:
            gifView
        case .none:
            EmptyView()
        }
    }
    
    private var imageView: some View {
        Group {
            if mediaURLs.count == 1 {
                singleImageView
            } else if mediaURLs.count == 2 {
                twoImageView
            } else if mediaURLs.count == 3 {
                threeImageView
            } else if mediaURLs.count == 4 {
                fourImageView
            } else {
                gridImageView
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: mediaHeight)
        .clipped()
        .cornerRadius(12)
    }
    
    private var singleImageView: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(
                LinearGradient(
                    colors: [Color.purple.opacity(0.6), Color.blue.opacity(0.4)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .overlay(
                Image(systemName: "photo")
                    .font(.system(size: 40))
                    .foregroundColor(.white)
            )
    }
    
    private var twoImageView: some View {
        HStack(spacing: 4) {
            ForEach(0..<2, id: \.self) { index in
                RoundedRectangle(cornerRadius: 8)
                    .fill(
                        LinearGradient(
                            colors: [Color.purple.opacity(0.6), Color.blue.opacity(0.4)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        Image(systemName: "photo")
                            .font(.system(size: 24))
                            .foregroundColor(.white)
                    )
            }
        }
    }
    
    private var threeImageView: some View {
        HStack(spacing: 4) {
            RoundedRectangle(cornerRadius: 8)
                .fill(
                    LinearGradient(
                        colors: [Color.purple.opacity(0.6), Color.blue.opacity(0.4)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    Image(systemName: "photo")
                        .font(.system(size: 24))
                        .foregroundColor(.white)
                )
            
            VStack(spacing: 4) {
                ForEach(0..<2, id: \.self) { index in
                    RoundedRectangle(cornerRadius: 8)
                        .fill(
                            LinearGradient(
                                colors: [Color.purple.opacity(0.6), Color.blue.opacity(0.4)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .overlay(
                            Image(systemName: "photo")
                                .font(.system(size: 20))
                                .foregroundColor(.white)
                        )
                }
            }
        }
    }
    
    private var fourImageView: some View {
        VStack(spacing: 4) {
            HStack(spacing: 4) {
                ForEach(0..<2, id: \.self) { index in
                    RoundedRectangle(cornerRadius: 8)
                        .fill(
                            LinearGradient(
                                colors: [Color.purple.opacity(0.6), Color.blue.opacity(0.4)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .overlay(
                            Image(systemName: "photo")
                                .font(.system(size: 20))
                                .foregroundColor(.white)
                        )
                }
            }
            
            HStack(spacing: 4) {
                ForEach(0..<2, id: \.self) { index in
                    RoundedRectangle(cornerRadius: 8)
                        .fill(
                            LinearGradient(
                                colors: [Color.purple.opacity(0.6), Color.blue.opacity(0.4)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .overlay(
                            Image(systemName: "photo")
                                .font(.system(size: 20))
                                .foregroundColor(.white)
                        )
                }
            }
        }
    }
    
    private var gridImageView: some View {
        VStack(spacing: 4) {
            HStack(spacing: 4) {
                ForEach(0..<2, id: \.self) { index in
                    RoundedRectangle(cornerRadius: 8)
                        .fill(
                            LinearGradient(
                                colors: [Color.purple.opacity(0.6), Color.blue.opacity(0.4)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .overlay(
                            Image(systemName: "photo")
                                .font(.system(size: 20))
                                .foregroundColor(.white)
                        )
                }
            }
            
            HStack(spacing: 4) {
                ForEach(0..<2, id: \.self) { index in
                    RoundedRectangle(cornerRadius: 8)
                        .fill(
                            LinearGradient(
                                colors: [Color.purple.opacity(0.6), Color.blue.opacity(0.4)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .overlay(
                            Group {
                                if index == 1 && mediaURLs.count > 4 {
                                    ZStack {
                                        Image(systemName: "photo")
                                            .font(.system(size: 20))
                                            .foregroundColor(.white)
                                        
                                        Text("+\(mediaURLs.count - 4)")
                                            .font(.system(size: 16, weight: .bold))
                                            .foregroundColor(.white)
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 4)
                                            .background(Color.black.opacity(0.7))
                                            .cornerRadius(8)
                                    }
                                } else {
                                    Image(systemName: "photo")
                                        .font(.system(size: 20))
                                        .foregroundColor(.white)
                                }
                            }
                        )
                }
            }
        }
    }
    
    private var videoView: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(
                    LinearGradient(
                        colors: [Color.purple.opacity(0.6), Color.blue.opacity(0.4)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            VStack(spacing: 8) {
                Image(systemName: "play.circle.fill")
                    .font(.system(size: 48))
                    .foregroundColor(.white)
                
                Text("Video")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
            }
        }
    }
    
    private var gifView: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(
                    LinearGradient(
                        colors: [Color.purple.opacity(0.6), Color.blue.opacity(0.4)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            VStack(spacing: 8) {
                Image(systemName: "play.circle.fill")
                    .font(.system(size: 48))
                    .foregroundColor(.white)
                
                Text("GIF")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
            }
        }
    }
    
    private var mediaHeight: CGFloat {
        switch mediaType {
        case .image:
            if mediaURLs.count == 1 {
                return 300
            } else if mediaURLs.count == 2 {
                return 200
            } else {
                return 250
            }
        case .video, .gif:
            return 300
        case .none:
            return 0
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        MediaView(mediaURLs: ["image1.jpg"], mediaType: .image)
        MediaView(mediaURLs: ["image1.jpg", "image2.jpg"], mediaType: .image)
        MediaView(mediaURLs: ["video1.mp4"], mediaType: .video)
    }
    .padding()
    .background(Color.black)
} 