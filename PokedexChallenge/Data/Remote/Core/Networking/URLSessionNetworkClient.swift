//
//  URLSessionNetworkClient.swift
//  PokedexChallenge
//
//  Created by Henry on 28/07/26.
//

import Foundation

final class URLSessionNetworkClient: NetworkClient{
    
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }

    func send<T: Decodable>(
        endpoint: Endpoint
    ) async throws -> T {

        do {

            var components = URLComponents(
                url: APIConfiguration.baseURL.appendingPathComponent(endpoint.path),
                resolvingAgainstBaseURL: false
            )

            components?.queryItems = endpoint.queryItems

            guard let url = components?.url else {
                throw NetworkError.invalidURL
            }

            var request = URLRequest(url: url)
            request.httpMethod = endpoint.method.rawValue
            
            request.httpBody = endpoint.body

            endpoint.headers?.forEach {
                request.setValue($0.value, forHTTPHeaderField: $0.key)
            }

            let (data, response) = try await session.data(for: request)

            guard let httpResponse = response as? HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }

            guard (200...299).contains(httpResponse.statusCode) else {
                throw NetworkError.httpError(statusCode: httpResponse.statusCode)
            }

            do {
                return try JSONDecoder().decode(T.self, from: data)
            } catch {
                throw NetworkError.decodingError
            }

        } catch let error as NetworkError {

            throw error

        } catch {

            throw NetworkError.unknown(error)

        }
    }
}
