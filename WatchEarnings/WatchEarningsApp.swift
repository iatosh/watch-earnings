import SwiftUI

@main
struct WatchEarningsApp: App {
    @StateObject private var viewModel = EarningsViewModel()
    @StateObject private var connectivity = ConnectivityManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
                .onReceive(connectivity.$receivedState) { state in
                    guard let state else { return }
                    viewModel.applyState(state)
                }
        }
    }
}
