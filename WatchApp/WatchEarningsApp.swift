import SwiftUI

@main
struct WatchEarningsApp: App {
    @StateObject private var viewModel = WatchViewModel()
    @StateObject private var connectivity = WatchConnectivityManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
                .environmentObject(connectivity)
        }
    }
}
