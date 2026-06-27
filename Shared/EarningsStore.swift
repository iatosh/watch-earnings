import Foundation

class EarningsStore {
    static let shared = EarningsStore()

    private let appGroupID = "group.com.watchearnings.app"
    private let defaults: UserDefaults

    private enum Keys {
        static let hourlyWage = "hourlyWage"
        static let workStartTime = "workStartTime"
        static let isWorking = "isWorking"
    }

    init() {
        defaults = UserDefaults(suiteName: appGroupID) ?? .standard
    }

    var hourlyWage: Double {
        get {
            let value = defaults.double(forKey: Keys.hourlyWage)
            return value > 0 ? value : 1000
        }
        set { defaults.set(newValue, forKey: Keys.hourlyWage) }
    }

    var workStartTime: Date? {
        get { defaults.object(forKey: Keys.workStartTime) as? Date }
        set { defaults.set(newValue, forKey: Keys.workStartTime) }
    }

    var isWorking: Bool {
        get { defaults.bool(forKey: Keys.isWorking) }
        set { defaults.set(newValue, forKey: Keys.isWorking) }
    }

    func startWork() {
        workStartTime = Date()
        isWorking = true
    }

    func stopWork() {
        isWorking = false
        workStartTime = nil
    }

    func currentEarnings(at date: Date = Date()) -> Double {
        guard isWorking, let startTime = workStartTime else { return 0 }
        let elapsed = date.timeIntervalSince(startTime)
        return max(0, hourlyWage * elapsed / 3600)
    }

    func elapsedTime(at date: Date = Date()) -> TimeInterval {
        guard isWorking, let startTime = workStartTime else { return 0 }
        return max(0, date.timeIntervalSince(startTime))
    }
}
