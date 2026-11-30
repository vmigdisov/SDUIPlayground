//
//  AppAssembler.swift
//  SDUIPlayground
//
//  Created by Vsevolod Migdisov on 30.11.2026.
//

import SwiftData

final class AppAssembler {
    
    let modelContainer: ModelContainer
    
    private let repository: any ScreenRepository

    private init(
        modelContainer: ModelContainer,
        repository: any ScreenRepository
    ) {
        self.modelContainer = modelContainer
        self.repository = repository
    }

    func makeMainViewModel() -> MainViewModel {
        MainViewModel(
            getScreenUseCase: GetScreenUseCaseImpl(repository: repository)
        )
    }
}

extension AppAssembler {
    
    static var production: AppAssembler = {
        let container: ModelContainer
        do {
            container = try ModelContainer(for: CachedScreen.self)
        } catch {
            let config = ModelConfiguration(isStoredInMemoryOnly: true)
            container = try! ModelContainer(for: CachedScreen.self, configurations: config)
        }
        let repository = ScreenRepositoryImpl(
            remote: RemoteScreenDataSource(),
            local: ScreenLocalStore(modelContainer: container)
        )
        return AppAssembler(modelContainer: container, repository: repository)
    }()
    
    static var preview: AppAssembler = {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try! ModelContainer(for: CachedScreen.self, configurations: config)
        let repository = ScreenRepositoryImpl(
            remote: MockScreenDataSource(),
            local: ScreenLocalStore(modelContainer: container)
        )
        return AppAssembler(modelContainer: container, repository: repository)
    }()
}
