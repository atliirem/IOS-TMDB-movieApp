import Foundation

enum APIConfigError: Error, LocalizedError {
    
    case fileNotFound
    case dataLoadingFailed(underlyingError: Error)
    case decodingFailed(underlyingError: Error)
    
    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "File not found"
            
        case .dataLoadingFailed(let error):
            return "Data loading failed. Underlying error: \(error.localizedDescription)"
            
        case .decodingFailed(let error):
            return "Decoding failed. Underlying error: \(error.localizedDescription)"
        }
    }
}

enum NetworkError: Error, LocalizedError {
    case badURLResponse(underlyingError: Error)
    case missingConfig
    case urlBuildFailed
    
    
    var errorDescription: String? {
        switch self {
        case .badURLResponse(underlyingError: let error):
            return "Bad URL response. Underlying error: \(error.localizedDescription)"
            
        case .missingConfig:
            return "Missing API configuration"
            
        case .urlBuildFailed:
            return "Failed to build URL"
        }
    }
}
