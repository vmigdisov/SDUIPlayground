import SwiftUI
import Playgrounds

struct ContentView: View {
    @State var viewModel: MainViewModel
    
    var body: some View {
        ZStack {
            if let screen = viewModel.screen {
                Text(screen.title ?? "")
            } else  {
                Text("Loading...")
            }
        }
        .onAppear {
            viewModel.getScreens()
        }
    }
}

//#Preview {
//    ContentView(viewModel: ViewModel())
//}
