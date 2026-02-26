//
//  FilmDataManager.swift
//  TMDB_MacOS_Diego Moreno
//
//  Created by Diego Moreno on 26/2/26.
//

import Foundation

class FilmDataManager {
    private let apiClient = FilmApiClient()
    let decoder = JSONDecoder()
    
    func getFilmDetail(filmID: Int) async throws -> FilmDetailModel {
        let dataIn = try await decoder.decode(FilmDetailModel.self, from: apiClient.getFilmDetail(filmID: filmID))
        return dataIn
    }
}
