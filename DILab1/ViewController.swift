//
//  ViewController.swift
//  DILab1
//
//  Created by Ahmed Tarek on 14/06/2026.
//

import UIKit

class ViewController: UIViewController {
    private var viewModel: MoviesViewModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        viewModel?.loadMovies()
    }
    
    func setViewModel(with viewModel: MoviesViewModel) {
        self.viewModel = viewModel
    }
}
