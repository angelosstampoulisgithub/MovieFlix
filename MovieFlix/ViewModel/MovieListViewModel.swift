//
//  MovieListViewModel.swift
//  MovieFlix
//
//  Created by Angelos Staboulis on 24/8/26.
//
import Observation
import Foundation
import SwiftUI

@MainActor
@Observable
final class MovieListViewModel{

    var movies: [Movie] = []
    var isLoading = false
    var errorMessage: String?

    private let service: MovieServiceProtocol

    init(service: MovieServiceProtocol) {
        self.service = service
    }

    func load() async {
        guard !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            movies = try await service.fetchPopular()
        } catch is CancellationError {
            return
        } catch {
            errorMessage = error.localizedDescription
        }
    }

}
