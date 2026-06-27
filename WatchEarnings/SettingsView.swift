import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var viewModel: EarningsViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var wageText: String = ""
    @FocusState private var wageFocused: Bool

    private let presets: [Double] = [1000, 1100, 1200, 1500, 2000]

    var body: some View {
        NavigationView {
            Form {
                Section {
                    HStack {
                        Text("¥").font(.title2).foregroundColor(.secondary)
                        TextField("時給を入力", text: $wageText)
                            .keyboardType(.numberPad)
                            .font(.title2)
                            .focused($wageFocused)
                        Text("/ 時間").foregroundColor(.secondary)
                    }
                } header: {
                    Text("時給設定")
                } footer: {
                    Text("アルバイト・パートタイムの時給を設定してください。")
                }

                Section(header: Text("クイック選択")) {
                    ForEach(presets, id: \.self) { preset in
                        Button {
                            wageText = String(Int(preset))
                            viewModel.setHourlyWage(preset)
                        } label: {
                            HStack {
                                Text(formatYen(preset) + " / 時間").foregroundColor(.primary)
                                Spacer()
                                if viewModel.hourlyWage == preset {
                                    Image(systemName: "checkmark").foregroundColor(.blue)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("設定")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("キャンセル") { dismiss() }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("完了") {
                        if let wage = Double(wageText), wage > 0 {
                            viewModel.setHourlyWage(wage)
                        }
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
            .onAppear {
                wageText = String(Int(viewModel.hourlyWage))
                wageFocused = true
            }
        }
    }
}
