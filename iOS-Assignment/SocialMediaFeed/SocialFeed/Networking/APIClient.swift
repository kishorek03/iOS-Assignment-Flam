import Foundation
import Combine

enum APIError: Error, LocalizedError {
    case invalidURL
    case networkError(Error)
    case decodingError(Error)
    case serverError(Int)
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .networkError(let error):
            return "Network error: \(error.localizedDescription)"
        case .decodingError(let error):
            return "Decoding error: \(error.localizedDescription)"
        case .serverError(let code):
            return "Server error: \(code)"
        case .unknown:
            return "Unknown error occurred"
        }
    }
}

class APIClient {
    static let shared = APIClient()
    
    private let baseURL = "https://api.socialfeed.com/v1"
    private let session = URLSession.shared
    
    private init() {}
    
    // MARK: - Generic Request Method
    
    func request<T: Codable>(_ endpoint: APIEndpoint) -> AnyPublisher<T, APIError> {
        guard let url = URL(string: baseURL + endpoint.path) else {
            return Fail(error: APIError.invalidURL).eraseToAnyPublisher()
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        if let body = endpoint.body {
            request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        }
        
        return session.dataTaskPublisher(for: request)
            .tryMap { data, response in
                guard let httpResponse = response as? HTTPURLResponse else {
                    throw APIError.unknown
                }
                
                if !(200...299).contains(httpResponse.statusCode) {
                    throw APIError.serverError(httpResponse.statusCode)
                }
                
                return data
            }
            .decode(type: T.self, decoder: JSONDecoder())
            .mapError { error in
                if let apiError = error as? APIError {
                    return apiError
                } else if error is DecodingError {
                    return APIError.decodingError(error)
                } else {
                    return APIError.networkError(error)
                }
            }
            .eraseToAnyPublisher()
    }
}

// MARK: - API Endpoints

enum APIEndpoint {
    case feed(cursor: String?)
    case post(id: String)
    case userProfile(id: String)
    case likePost(id: String)
    case unlikePost(id: String)
    case bookmarkPost(id: String)
    case unbookmarkPost(id: String)
    case comment(postId: String, content: String)
    case likeComment(id: String)
    case unlikeComment(id: String)
    
    var path: String {
        switch self {
        case .feed:
            return "/feed"
        case .post(let id):
            return "/posts/\(id)"
        case .userProfile(let id):
            return "/users/\(id)"
        case .likePost(let id):
            return "/posts/\(id)/like"
        case .unlikePost(let id):
            return "/posts/\(id)/unlike"
        case .bookmarkPost(let id):
            return "/posts/\(id)/bookmark"
        case .unbookmarkPost(let id):
            return "/posts/\(id)/unbookmark"
        case .comment:
            return "/comments"
        case .likeComment(let id):
            return "/comments/\(id)/like"
        case .unlikeComment(let id):
            return "/comments/\(id)/unlike"
        }
    }
    
    var method: HTTPMethod {
        switch self {
        case .feed, .post, .userProfile:
            return .GET
        case .likePost, .unlikePost, .bookmarkPost, .unbookmarkPost, .likeComment, .unlikeComment:
            return .POST
        case .comment:
            return .POST
        }
    }
    
    var body: [String: Any]? {
        switch self {
        case .comment(_, let content):
            return ["content": content]
        default:
            return nil
        }
    }
    
    var queryItems: [URLQueryItem]? {
        switch self {
        case .feed(let cursor):
            var items: [URLQueryItem] = []
            if let cursor = cursor {
                items.append(URLQueryItem(name: "cursor", value: cursor))
            }
            return items.isEmpty ? nil : items
        default:
            return nil
        }
    }
}

enum HTTPMethod: String {
    case GET = "GET"
    case POST = "POST"
    case PUT = "PUT"
    case DELETE = "DELETE"
} 