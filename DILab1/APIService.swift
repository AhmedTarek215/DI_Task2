//
//  APIService.swift
//  DILab1
//
//  Created by Ahmed Tarek on 14/06/2026.
//

import Foundation

protocol APIServiceProtocol {
    func fetchMovies() -> [Movie]
}

class APIService : APIServiceProtocol {
    func fetchMovies() -> [Movie] {
        return [
            Movie(id: 1, title: "Inception"),
            Movie(id: 2, title: "The Matrix"),
            Movie(id: 3, title: "Interstellar")
        ]
    }
}
