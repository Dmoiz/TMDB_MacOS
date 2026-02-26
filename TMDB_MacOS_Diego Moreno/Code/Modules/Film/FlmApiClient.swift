//
//  FlmApiClient.swift
//  TMDB_MacOS_Diego Moreno
//
//  Created by Diego Moreno on 26/2/26.
//

import Foundation

class FilmApiClient: BaseAPIClient {
    private let filmIDEndpoint = "movie/"
    
    func getFilmDetail(filmID: Int) async throws -> Data {
        return try await request("\(filmIDEndpoint)\(filmID)").0
    }
}
