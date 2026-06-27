import SwiftUI
import WidgetKit

@MainActor
class EarningsViewModel: ObservableObject {
    @Published var isWorking: Bool = false
    @Published var currentEarnings: Double = 0
    @Published var elapsedTime: TimeInterval = 0
    @Published var hourlyWage: Double = 1000

    private let store = EarningsStore.shared
    private var timer: Timer?

    init() {
        hourlyWage = store.hourlyWage
        isWorking = store.isWorking
        updateStats()
        startTimer()
    }

    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            Task { @MainActor [weak self] in self?.updateStats() }
        }
    }

    private func updateStats() {
        isWorking = store.isWorking
        currentEarnings = store.currentEarnings()
        elapsedTime = store.elapsedTime()
    }

    func toggleWork() {
        if store.isWorking { store.stopWork() } else { store.startWork() }
        updateStats()
    }

    func setHourlyWage(_ wage: Double) {
        store.hourlyWage = wage
        hourlyWage = wage
    }

    func applyState(_ state: [String: Any]) {
        if let wage = state["hourlyWage"] as? Double {
            store.hourlyWage = wage
            hourlyWage = wage
        }
        if let working = state["isWorking"] as? Bool {
            store.isWorking = working
        }
        if let t = state["workStartTime"] as? TimeInterval {
            store.workStartTime = Date(timeIntervalSince1970: t)
        } else if !(state["isWorking"] as? Bool ?? false) {
            store.workStartTime = nil
        }
        updateStats()
    }

    var formattedEarnings: String { formatYen(currentEarnings) }
    var formattedElapsedTime: String { formatElapsedTime(elapsedTime) }
}
