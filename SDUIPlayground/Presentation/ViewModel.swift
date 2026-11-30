//
//  ViewModel.swift
//  SDUIPlayground
//
//  Created by Vsevolod Migdisov on 27.11.2026.
//

import SwiftUI
import Foundation

@Observable
final class MainViewModel {
    
    var screen: Screen?
    
    private let getScreenUseCase: GetScreenUseCase
    
    init(getScreenUseCase: GetScreenUseCase) {
        self.getScreenUseCase = getScreenUseCase
    }
    
    func getScreens() {
        guard let url = URL(string: "https://vmigdisov.github.io/SDUIPlayground/simple_list.json") else { return }
        
        Task {
            screen = try? await getScreenUseCase(id: "", url: url, version: 0)
        }
    }
}
