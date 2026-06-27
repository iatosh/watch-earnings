import SwiftUI
import WidgetKit

// MARK: - Circular（小さな丸型）
struct CircularView: View {
    let entry: EarningsEntry

    var body: some View {
        ZStack {
            if entry.isWorking {
                Circle().fill(Color.green.opacity(0.15))
            }
            VStack(spacing: 1) {
                Image(systemName: entry.isWorking ? "yensign.circle.fill" : "yensign.circle")
                    .font(.caption2)
                    .foregroundColor(entry.isWorking ? .green : .secondary)
                Text(compactAmount)
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundColor(entry.isWorking ? .green : .primary)
                    .minimumScaleFactor(0.6)
                    .lineLimit(1)
            }
        }
    }

    private var compactAmount: String {
        if entry.earnings >= 10000 {
            return String(format: "%.1f万", entry.earnings / 10000)
        } else {
            return "¥\(Int(entry.earnings))"
        }
    }
}

// MARK: - Rectangular（横長）
struct RectangularView: View {
    let entry: EarningsEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Label(
                entry.isWorking ? "稼ぎ中" : "待機中",
                systemImage: entry.isWorking ? "yensign.circle.fill" : "yensign.circle"
            )
            .font(.caption2)
            .foregroundColor(entry.isWorking ? .green : .secondary)

            Text(formatYen(entry.earnings))
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundColor(entry.isWorking ? .green : .primary)
                .minimumScaleFactor(0.7)
                .lineLimit(1)

            if entry.isWorking {
                Text(formatElapsedTime(entry.elapsedTime))
                    .font(.caption2)
                    .foregroundColor(.secondary)
                    .monospacedDigit()
            } else {
                Text(formatYen(entry.hourlyWage) + " / 時間")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

// MARK: - Inline（一行テキスト）
struct InlineView: View {
    let entry: EarningsEntry

    var body: some View {
        if entry.isWorking {
            Label(formatYen(entry.earnings), systemImage: "yensign.circle.fill")
        } else {
            Label("待機中", systemImage: "yensign.circle")
        }
    }
}

// MARK: - Corner（角のコンプリケーション）
struct CornerView: View {
    let entry: EarningsEntry

    var body: some View {
        Image(systemName: entry.isWorking ? "yensign.circle.fill" : "yensign.circle")
            .foregroundColor(entry.isWorking ? .green : .secondary)
            .widgetLabel {
                Text(entry.isWorking ? formatYen(entry.earnings) : "¥0")
                    .foregroundColor(entry.isWorking ? .green : .primary)
            }
    }
}
