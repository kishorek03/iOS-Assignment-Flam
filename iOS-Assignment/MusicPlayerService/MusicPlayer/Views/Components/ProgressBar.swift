import SwiftUI

struct ProgressBar: View {
    let progress: Double
    @State private var isDragging = false
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                // Background Track
                RoundedRectangle(cornerRadius: 2)
                    .fill(Color.gray.opacity(0.3))
                    .frame(height: 4)
                
                // Progress Track
                RoundedRectangle(cornerRadius: 2)
                    .fill(
                        LinearGradient(
                            colors: [Color.purple, Color.blue],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(width: geometry.size.width * progress, height: 4)
                    .animation(.easeInOut(duration: 0.1), value: progress)
                
                // Progress Handle
                Circle()
                    .fill(Color.white)
                    .frame(width: 12, height: 12)
                    .shadow(color: Color.black.opacity(0.3), radius: 2, x: 0, y: 1)
                    .offset(x: (geometry.size.width * progress) - 6)
                    .animation(.easeInOut(duration: 0.1), value: progress)
                    .scaleEffect(isDragging ? 1.2 : 1.0)
                    .animation(.easeInOut(duration: 0.2), value: isDragging)
            }
        }
    }
}

struct SeekableProgressBar: View {
    let progress: Double
    let onSeek: (Double) -> Void
    @State private var isDragging = false
    @State private var dragProgress: Double = 0
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                // Background Track
                RoundedRectangle(cornerRadius: 2)
                    .fill(Color.gray.opacity(0.3))
                    .frame(height: 4)
                
                // Progress Track
                RoundedRectangle(cornerRadius: 2)
                    .fill(
                        LinearGradient(
                            colors: [Color.purple, Color.blue],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(width: geometry.size.width * (isDragging ? dragProgress : progress), height: 4)
                    .animation(.easeInOut(duration: 0.1), value: isDragging ? dragProgress : progress)
                
                // Progress Handle
                Circle()
                    .fill(Color.white)
                    .frame(width: 12, height: 12)
                    .shadow(color: Color.black.opacity(0.3), radius: 2, x: 0, y: 1)
                    .offset(x: (geometry.size.width * (isDragging ? dragProgress : progress)) - 6)
                    .animation(.easeInOut(duration: 0.1), value: isDragging ? dragProgress : progress)
                    .scaleEffect(isDragging ? 1.2 : 1.0)
                    .animation(.easeInOut(duration: 0.2), value: isDragging)
                    .gesture(
                        DragGesture(minimumDistance: 0)
                            .onChanged { value in
                                isDragging = true
                                let newProgress = max(0, min(1, value.location.x / geometry.size.width))
                                dragProgress = newProgress
                            }
                            .onEnded { value in
                                isDragging = false
                                let finalProgress = max(0, min(1, value.location.x / geometry.size.width))
                                onSeek(finalProgress)
                            }
                    )
            }
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        ProgressBar(progress: 0.3)
            .frame(height: 4)
        
        SeekableProgressBar(progress: 0.6) { newProgress in
            print("Seek to: \(newProgress)")
        }
        .frame(height: 4)
    }
    .padding()
} 