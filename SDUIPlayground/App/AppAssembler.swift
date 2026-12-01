//
//  AppAssembler.swift
//  SDUIPlayground
//
//  Created by Vsevolod Migdisov on 30.11.2026.
//

import SwiftData

/// Composition root: builds the object graph and hands out view models.
final class AppAssembler {
    
    /// Shared container. Expose it for views that use `@Query`
    let modelContainer: ModelContainer
    
    private let repository: any ScreenRepository

    private init(
        modelContainer: ModelContainer,
        repository: any ScreenRepository
    ) {
        self.modelContainer = modelContainer
        self.repository = repository
    }

    /// Returns a new instance of the main model.
    func makeMainViewModel() -> MainViewModel {
        MainViewModel(
            getScreenUseCase: GetScreenUseCaseImpl(repository: repository)
        )
    }
}

extension AppAssembler {
    
    /// Production network and a persistent store.
    static var production: AppAssembler = {
        let container = makeContainer()
        let repository = ScreenRepositoryImpl(
            remote: RemoteScreenDataSource(),
            local: ScreenLocalStore(modelContainer: container)
        )
        return AppAssembler(modelContainer: container, repository: repository)
    }()
    
    /// Mock network and an in-memory store, for previews.
    static var preview: AppAssembler = {
        let container = makeContainer(inMemory: true)
        let repository = ScreenRepositoryImpl(
            remote: MockScreenDataSource(),
            local: ScreenLocalStore(modelContainer: container)
        )
        return AppAssembler(modelContainer: container, repository: repository)
    }()
    
    /// Creates the SwiftData container for all cache models.
    /// - Parameter inMemory: Pass `true` to skip the disk store (previews and tests).
    private static func makeContainer(inMemory: Bool = false) -> ModelContainer {
        let config = ModelConfiguration(isStoredInMemoryOnly: inMemory)
        do {
            return try ModelContainer(for: CachedScreen.self, configurations: config)
        } catch {
            fatalError("Failed to create ModelContainer (inMemory: \(inMemory)): \(error)")
        }
    }
}
