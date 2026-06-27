import WatchConnectivity
import Combine

class WatchConnectivityManager: NSObject, ObservableObject, WCSessionDelegate {
    @Published var receivedState: [String: Any]? = nil

    override init() {
        super.init()
        guard WCSession.isSupported() else { return }
        WCSession.default.delegate = self
        WCSession.default.activate()
    }

    func sendState() {
        let store = EarningsStore.shared
        var msg: [String: Any] = [
            "hourlyWage": store.hourlyWage,
            "isWorking": store.isWorking,
        ]
        if let t = store.workStartTime {
            msg["workStartTime"] = t.timeIntervalSince1970
        }
        if WCSession.default.isReachable {
            WCSession.default.sendMessage(msg, replyHandler: nil)
        } else {
            try? WCSession.default.updateApplicationContext(msg)
        }
    }

    // MARK: - WCSessionDelegate

    func session(_ session: WCSession, activationDidCompleteWith state: WCSessionActivationState, error: Error?) {}

    func session(_ session: WCSession, didReceiveApplicationContext context: [String: Any]) {
        DispatchQueue.main.async { self.receivedState = context }
    }

    func session(_ session: WCSession, didReceiveMessage message: [String: Any]) {
        DispatchQueue.main.async { self.receivedState = message }
    }
}
