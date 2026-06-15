//
//  MoviesUseCase.swift
//  DILab1
//
//  Created by Ahmed Tarek on 14/06/2026.
//

import Foundation


protocol MoviesUseCaseProtocol {
    func getMovies() -> [Movie]
}

class MoviesUseCase: MoviesUseCaseProtocol {
    private let apiService: APIService
    
    init(apiService: APIService) {
        self.apiService = apiService
    }
    
    func getMovies() -> [Movie] {
        return apiService.fetchMovies()
    }
}
