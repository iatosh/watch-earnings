import WidgetKit
import SwiftUI

struct EarningsEntry: TimelineEntry {
    let date: Date
    let earnings: Double
    let isWorking: Bool
    let hourlyWage: Double
    let elapsedTime: TimeInterval
}

struct EarningsTimelineProvider: TimelineProvider {
    private let store = EarningsStore.shared

    func placeholder(in context: Context) -> EarningsEntry {
        EarningsEntry(date: Date(), earnings: 1234, isWorking: true, hourlyWage: 1000, elapsedTime: 4000)
    }

    func getSnapshot(in context: Context, completion: @escaping (EarningsEntry) -> Void) {
        completion(makeEntry(for: Date()))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<EarningsEntry>) -> Void) {
        let now = Date()
        var entries: [EarningsEntry] = []

        if store.isWorking {
            // 1分ごとにエントリを生成（60分分）
            for minute in 0..<60 {
                let date = Calendar.current.date(byAdding: .minute, value: minute, to: now)!
                entries.append(makeEntry(for: date))
            }
            let refresh = Calendar.current.date(byAdding: .hour, value: 1, to: now)!
            completion(Timeline(entries: entries, policy: .after(refresh)))
        } else {
            entries.append(makeEntry(for: now))
            // 待機中は翌日にリフレッシュ
            let refresh = Calendar.current.date(byAdding: .day, value: 1, to: now)!
            completion(Timeline(entries: entries, policy: .after(refresh)))
        }
    }

    private func makeEntry(for date: Date) -> EarningsEntry {
        EarningsEntry(
            date: date,
            earnings: store.currentEarnings(at: date),
            isWorking: store.isWorking,
            hourlyWage: store.hourlyWage,
            elapsedTime: store.elapsedTime(at: date)
        )
    }
}
