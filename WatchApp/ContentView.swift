import SwiftUI

struct ContentView: View {
    @EnvironmentObject var viewModel: WatchViewModel
    @EnvironmentObject var connectivity: WatchConnectivityManager

    var body: some View {
        VStack(spacing: 10) {
            statusLabel
            earningsText
            if viewModel.isWorking { elapsedText }
            Spacer(minLength: 4)
            toggleButton
        }
        .padding(.horizontal, 12)
        .onReceive(connectivity.$receivedState) { state in
            guard let state else { return }
            viewModel.applyState(state)
        }
    }

    private var statusLabel: some View {
        Label(
            viewModel.isWorking ? "稼ぎ中" : "待機中",
            systemImage: viewModel.isWorking ? "yensign.circle.fill" : "yensign.circle"
        )
        .font(.caption)
        .foregroundColor(viewModel.isWorking ? .green : .secondary)
    }

    private var earningsText: some View {
        Text(viewModel.formattedEarnings)
            .font(.system(size: 34, weight: .bold, design: .rounded))
            .foregroundColor(viewModel.isWorking ? .green : .primary)
            .minimumScaleFactor(0.6)
            .lineLimit(1)
            .monospacedDigit()
    }

    private var elapsedText: some View {
        Text(viewModel.formattedElapsedTime)
            .font(.caption2)
            .foregroundColor(.secondary)
            .monospacedDigit()
    }

    private var toggleButton: some View {
        Button {
            viewModel.toggleWork()
            connectivity.sendState()
        } label: {
            HStack(spacing: 6) {
                Image(systemName: viewModel.isWorking ? "stop.fill" : "play.fill")
                Text(viewModel.isWorking ? "終了" : "開始")
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background(viewModel.isWorking ? Color.red : Color.green)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .buttonStyle(.plain)
    }
}
