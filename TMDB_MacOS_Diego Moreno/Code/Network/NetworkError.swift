//
//  NetworkError.swift
//  TMDB_MacOS_Diego Moreno
//
//  Created by Diego Moreno on 25/2/26.
//

import Foundation

enum NetworkError: Error {
    case badResponse
    case needsAuth
    case serviceDown
    case notFound
    case unkown
}
