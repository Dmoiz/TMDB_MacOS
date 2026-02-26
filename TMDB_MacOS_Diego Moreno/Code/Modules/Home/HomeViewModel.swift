//
//  HomeViewModel.swift
//  TMDB_MacOS_Diego Moreno
//
//  Created by Diego Moreno on 25/2/26.
//

import Foundation
import Combine

@MainActor
class HomeViewModel: ObservableObject {
    
    @Published var popularFilms: [Result] = []
    
    private let homeDataManager = HomeDataManager()
    
    var cancellables = Set<AnyCancellable>()
    
    func getPopularFilms() async {
        do {
            let response = try await homeDataManager.getPopularFilms()
            DispatchQueue.main.async {
                self.popularFilms.append(contentsOf: response.results)
            }
        } catch {
            print("Error loading films: \(error)")
        }
    }
}
