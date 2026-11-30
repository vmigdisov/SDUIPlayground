import SwiftUI

@main struct MyApp: App {
    let mainViewModel = AppAssembler.production.makeMainViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: mainViewModel)
        }
    }
}
