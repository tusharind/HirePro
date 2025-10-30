import SwiftUI

final class APIService {
    static let shared = APIService()

    private init() {}

    func request<T: Decodable>(_ endpoint: Endpoint, responseType: T.Type)
        async throws -> T
    {
        guard let url = URL(string: NetworkConstants.baseURL + endpoint.path)
        else {
            throw NetworkError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue

        endpoint.headers?.forEach {
            request.setValue($1, forHTTPHeaderField: $0)
        }

        if let token = SessionManager.shared.token {
            print("Sending token:", token)
            request.setValue(
                "Bearer \(token)",
                forHTTPHeaderField: "Authorization"
            )
        } else {
            print("No token available")
        }

        if let body = endpoint.body {
            request.httpBody = try JSONEncoder().encode(body)
        }

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse,
            (200..<300).contains(httpResponse.statusCode)
        else {
            throw NetworkError.invalidResponse
        }

        return try JSONDecoder().decode(T.self, from: data)
    }
}
