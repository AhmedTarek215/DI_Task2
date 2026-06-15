//
//  Factory.swift
//  DILab1
//
//  Created by Ahmed Tarek on 15/06/2026.
//

import Foundation
import UIKit

protocol VCFactory {
    func makeVC() -> UIViewController
}

class MainViewControllerFactory: VCFactory {
    func makeVC() -> UIViewController {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: "HomeVC") as! ViewController
        
        let viewModel = DIContainer.shared.resolve(MoviesViewModel.self)
        vc.setViewModel(with: viewModel)
        
        return vc
    }
}

class SecondViewControllerFactory: VCFactory {
    private let container: DIContainer
    
    init(container: DIContainer) {
        self.container = container
    }
    
    func makeVC() -> UIViewController {
        let vc = container.resolve(SecondViewController.self)
        vc.modalTransitionStyle = .flipHorizontal
        vc.modalPresentationStyle = .fullScreen
        return vc
    }
}
