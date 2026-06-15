//
//  MoviesViewModel.swift
//  DILab1
//
//  Created by Ahmed Tarek on 14/06/2026.
//

import Foundation


class MoviesViewModel {
    private let useCase: MoviesUseCaseProtocol
    
    init(useCase: MoviesUseCaseProtocol) {
        self.useCase = useCase
    }
    
    func loadMovies() {
        let movies = useCase.getMovies()
        
        for movie in movies {
            print("\(movie.id): \(movie.title)")
        }
    }
}
