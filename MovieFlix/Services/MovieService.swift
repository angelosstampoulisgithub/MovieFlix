//
//  MovieService.swift
//  MovieFlix
//
//  Created by Angelos Staboulis on 24/8/26.
//

import Foundation


enum MovieServiceError: Error {
    case invalidURL
    case invalidResponse
    case httpError(Int)
}

protocol MovieServiceProtocol {
    func fetchPopular() async throws -> [Movie]
}



final class MovieService: MovieServiceProtocol {

    private let session: URLSession
    private let apiKey: String

    init(
        session: URLSession = .shared,
        apiKey: String
    ) {
        self.session = session
        self.apiKey = apiKey
    }

    func fetchPopular() async throws -> [Movie] {

        var components = URLComponents(
            string: "https://api.themoviedb.org/3/movie/popular"
        )

        components?.queryItems = [
            URLQueryItem(name: "api_key", value: apiKey),
            URLQueryItem(name: "language", value: "en-US"),
            URLQueryItem(name: "page", value: "1")
        ]

        guard let url = components?.url else {
            throw MovieServiceError.invalidURL
        }

        let (data, response) = try await session.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw MovieServiceError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw MovieServiceError.httpError(httpResponse.statusCode)
        }

        let decodedResponse = try JSONDecoder().decode(
            MovieResponse.self,
            from: data
        )

        return decodedResponse.results
    }
}
