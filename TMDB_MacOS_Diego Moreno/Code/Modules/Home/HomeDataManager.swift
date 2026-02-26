//
//  HomeDataManager.swift
//  TMDB_MacOS_Diego Moreno
//
//  Created by Diego Moreno on 25/2/26.
//

import Foundation

class HomeDataManager {
    
    private let apiClient = HomeAPIClient()
    private let decoder = JSONDecoder()
    
    func getPopularFilms() async throws -> PopularFilmModel {
        let dataIn = try await decoder.decode(PopularFilmModel.self, from: apiClient.getPopularMovies())
        return dataIn
    }
}
