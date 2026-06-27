# 稼ぎ時計

バイト中にApple Watchのコンプリケーションで現在稼いだ額をリアルタイム表示するアプリ。

## 機能

- **時給設定** — 設定画面で時給を入力 / プリセットから選択
- **バイト開始/終了** — ボタン一つで計測スタート
- **リアルタイム稼ぎ表示** — iPhone・Apple Watch 両方で秒単位更新
- **iPhone ↔ Watch 同期** — WatchConnectivity でどちらから操作しても即反映
- **コンプリケーション 4種対応**
  - `accessoryCircular` — 小さな丸型（常時表示OK）
  - `accessoryRectangular` — 横長（稼ぎ額 + 経過時間）
  - `accessoryInline` — 一行テキスト
  - `accessoryCorner` — 角型

## セットアップ（Mac で実施）

### 1. xcodegen インストール
```bash
brew install xcodegen
```

### 2. Xcode プロジェクト生成
```bash
cd watch-earnings
xcodegen generate
open WatchEarnings.xcodeproj
```

### 3. App Group 設定（Xcode）
3つのターゲットそれぞれで設定が必要です。

| ターゲット | 手順 |
|-----------|------|
| WatchEarnings | Signing & Capabilities → + Capability → App Groups → `group.com.watchearnings.app` を追加 |
| WatchApp | 同上 |
| Complication | 同上 |

### 4. Bundle ID 変更（任意）
`project.yml` の `bundleIdPrefix: com.watchearnings` を自分の Team ID に合わせて変更してください。

### 5. 実機にビルド
- iPhone と Apple Watch を接続
- Xcode で `WatchEarnings` スキームを選択してビルド

### 6. コンプリケーション追加
1. Apple Watch の文字盤を長押し
2. コンプリケーションのスロットをタップ
3. **「稼ぎ時計」** を選択

## アーキテクチャ

```
Shared/
  EarningsStore.swift        App Group UserDefaults でデータ共有
  EarningsFormatter.swift    円・時間フォーマット

WatchEarnings/               iOS アプリ
  ContentView.swift          メイン画面（稼ぎ額・開始/終了ボタン）
  SettingsView.swift         時給設定
  EarningsViewModel.swift    状態管理（1秒タイマー）
  ConnectivityManager.swift  WatchConnectivity（iPhone側）

WatchApp/                    watchOS アプリ
  ContentView.swift          Watch 画面（コンパクト表示）
  WatchViewModel.swift       状態管理
  WatchConnectivityManager.swift  Watch 側 Connectivity

Complication/                WidgetKit コンプリケーション
  ComplicationProvider.swift 1分ごとのタイムライン生成
  ComplicationViews.swift    4種類のコンプリケーションビュー
  ComplicationWidget.swift   Widget 定義
```

### データフロー
```
App Group UserDefaults (group.com.watchearnings.app)
   ↑↓ 読み書き          ↑↓ 読み書き          ↑ 読み込みのみ
iPhone App    ←WatchConnectivity→  Watch App ───→ Complication
                                       ↓
                              WidgetCenter.reloadAllTimelines()
```

## 必要環境

- Xcode 15.0+
- iOS 16.0+
- watchOS 9.0+
- [xcodegen](https://github.com/yonaskolb/XcodeGen) 2.36+
