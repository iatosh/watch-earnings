import WidgetKit
import SwiftUI

struct EarningsComplicationWidget: Widget {
    let kind = "EarningsComplication"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: EarningsTimelineProvider()) { entry in
            EarningsEntryView(entry: entry)
        }
        .configurationDisplayName("稼ぎ時計")
        .description("バイト中に稼いだ額をリアルタイムで表示します。")
        .supportedFamilies([
            .accessoryCircular,
            .accessoryRectangular,
            .accessoryInline,
            .accessoryCorner,
        ])
    }
}

struct EarningsEntryView: View {
    @Environment(\.widgetFamily) var family
    let entry: EarningsEntry

    var body: some View {
        switch family {
        case .accessoryCircular:    CircularView(entry: entry)
        case .accessoryRectangular: RectangularView(entry: entry)
        case .accessoryInline:      InlineView(entry: entry)
        case .accessoryCorner:      CornerView(entry: entry)
        default:                    CircularView(entry: entry)
        }
    }
}
