import SwiftUI

struct ContentView: View {
    @EnvironmentObject var viewModel: EarningsViewModel
    @StateObject private var connectivity = ConnectivityManager()
    @State private var showSettings = false

    var body: some View {
        NavigationView {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()
                VStack(spacing: 20) {
                    earningsCard
                    wageRow
                    toggleButton
                    Spacer()
                }
                .padding()
            }
            .navigationTitle("稼ぎ時計")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { showSettings = true } label: {
                        Image(systemName: "gearshape.fill")
                    }
                }
            }
            .sheet(isPresented: $showSettings) {
                SettingsView().environmentObject(viewModel)
            }
        }
    }

    private var earningsCard: some View {
        VStack(spacing: 8) {
            Label(
                viewModel.isWorking ? "現在稼いだ額" : "稼いでいません",
                systemImage: viewModel.isWorking ? "yensign.circle.fill" : "yensign.circle"
            )
            .font(.headline)
            .foregroundColor(viewModel.isWorking ? .green : .secondary)

            Text(viewModel.formattedEarnings)
                .font(.system(size: 56, weight: .bold, design: .rounded))
                .foregroundColor(viewModel.isWorking ? .green : .primary)
                .contentTransition(.numericText())
                .animation(.linear(duration: 0.3), value: viewModel.currentEarnings)
                .monospacedDigit()

            if viewModel.isWorking {
                Text(viewModel.formattedElapsedTime)
                    .font(.title3)
                    .foregroundColor(.secondary)
                    .monospacedDigit()
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity)
        .background(.background)
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.05), radius: 8)
    }

    private var wageRow: some View {
        HStack {
            Label("時給", systemImage: "clock.fill")
                .foregroundColor(.secondary)
            Spacer()
            Text(formatYen(viewModel.hourlyWage) + " / 時間")
                .fontWeight(.semibold)
        }
        .padding()
        .background(.background)
        .cornerRadius(16)
    }

    private var toggleButton: some View {
        Button {
            viewModel.toggleWork()
            connectivity.sendState()
        } label: {
            HStack(spacing: 12) {
                Image(systemName: viewModel.isWorking ? "stop.fill" : "play.fill")
                    .font(.title3)
                Text(viewModel.isWorking ? "バイト終了" : "バイト開始")
                    .font(.title2.bold())
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)
            .background(viewModel.isWorking ? Color.red : Color.green)
            .foregroundColor(.white)
            .cornerRadius(20)
        }
    }
}
