import WatchConnectivity
import Combine

class ConnectivityManager: NSObject, ObservableObject, WCSessionDelegate {
    @Published var receivedState: [String: Any]? = nil

    override init() {
        super.init()
        guard WCSession.isSupported() else { return }
        WCSession.default.delegate = self
        WCSession.default.activate()
    }

    func sendState() {
        guard WCSession.default.isPaired,
              WCSession.default.isWatchAppInstalled else { return }
        let store = EarningsStore.shared
        var context: [String: Any] = [
            "hourlyWage": store.hourlyWage,
            "isWorking": store.isWorking,
        ]
        if let t = store.workStartTime {
            context["workStartTime"] = t.timeIntervalSince1970
        }
        try? WCSession.default.updateApplicationContext(context)
    }

    // MARK: - WCSessionDelegate

    func session(_ session: WCSession, activationDidCompleteWith state: WCSessionActivationState, error: Error?) {}
    func sessionDidBecomeInactive(_ session: WCSession) {}
    func sessionDidDeactivate(_ session: WCSession) { WCSession.default.activate() }

    func session(_ session: WCSession, didReceiveApplicationContext context: [String: Any]) {
        DispatchQueue.main.async { self.receivedState = context }
    }

    func session(_ session: WCSession, didReceiveMessage message: [String: Any]) {
        DispatchQueue.main.async { self.receivedState = message }
    }
}
