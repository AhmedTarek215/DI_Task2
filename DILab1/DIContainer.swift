import Foundation

class DIContainer {
    static let shared = DIContainer()
    
    private var services: [String: Any] = [:]
    
    private init() {
        registerDependencies()
    }
    
    func register<T>(_ type: T.Type, factory: @escaping () -> T) {
        let key = String(describing: type)
        services[key] = factory
    }
    
    func resolve<T>(_ type: T.Type) -> T {
        let key = String(describing: type)
        guard let factory = services[key] as? () -> T else {
            fatalError("No factory registered for \(key)")
        }
        return factory()
    }
    
    private func registerDependencies() {
        register(APIService.self) { APIService() }
        
        register(MoviesUseCaseProtocol.self) {
            MoviesUseCase(apiService: self.resolve(APIService.self))
        }
        
        register(MoviesViewModel.self) {
            MoviesViewModel(useCase: self.resolve(MoviesUseCaseProtocol.self))
        }
        
        register(SecondViewController.self) {
            SecondViewController(viewModel: self.resolve(MoviesViewModel.self))
        }
    }
}
