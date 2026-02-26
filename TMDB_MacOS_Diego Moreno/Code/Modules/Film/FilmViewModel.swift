//
//  FilmViewModel.swift
//  TMDB_MacOS_Diego Moreno
//
//  Created by Diego Moreno on 26/2/26.
//

import Foundation
import Combine

@MainActor
class FilmViewModel: ObservableObject {
    
    @Published var filmDetail: FilmDetailModel?
    private let dataManager = FilmDataManager()
    
    var cancellables = Set<AnyCancellable>()
    
    func getFilmDetail(filmID: Int) async {
        do {
            filmDetail = try await dataManager.getFilmDetail(filmID: filmID)
        } catch {
            print("Error: \(error)")
        }
    }
}
