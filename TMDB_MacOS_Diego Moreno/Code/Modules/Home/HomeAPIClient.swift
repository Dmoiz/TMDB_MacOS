//
//  HomeAPIClient.swift
//  TMDB_MacOS_Diego Moreno
//
//  Created by Diego Moreno on 25/2/26.
//

import Foundation

class HomeAPIClient: BaseAPIClient {
    private let popularMoviesEndpoint = "movie/popular"
    
    func getPopularMovies() async throws -> Data {
        return try await request(popularMoviesEndpoint).0
    }

}
