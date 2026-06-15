//
//  SecondViewController.swift
//  DILab1
//
//  Created by Ahmed Tarek on 15/06/2026.
//

import UIKit

class SecondViewController: UIViewController {

    var viewModel: MoviesViewModel

    init(viewModel: MoviesViewModel) {
        self.viewModel = viewModel
        super.init(nibName: "SecondViewController", bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        viewModel.loadMovies()
    }
}
