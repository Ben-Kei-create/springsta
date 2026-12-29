# Springsta（Spring Boot 学習） — 申請前チェック

状態: App Store 申請向けの品質上げと監査を実施（2026-12-28）。この Linux 環境では Xcode ビルドは未実施。

## このブランチで直したこと
- 本番アプリアイコン（1024×1024 RGB、アルファなし）を `AppIcon.appiconset` に配置
- UI/UX: コードブロックのコントラスト、クイズ正誤フィードバックとハプティクス、進捗バー、復習キュー、空状態、統計タブ、iPad の読みやすい幅
- 仮の広告バナーを削除（AdMob / ATT / SKAdNetwork は未使用）
- 学習・問題・統計の3タブ構成にし、無料でも基礎学習と統計へ到達できるようにした
- 進捗の UserDefaults 永続化を維持し、iCloud KVS 同期後も端末へ書き戻すようにした
- デプロイターゲットを 26.5 から 17.0 へ変更
- 商標セーフな非提携表記、サポート / プライバシーの GiveTeX URL、`AppStore_Metadata.md` を追加

## Xcodeでのビルド手順
1. `git clone https://github.com/Ben-Kei-create/springsta.git && cd springsta && git checkout cursor/springsta-quality-up-b7a5`
2. Xcodeで直接開けます（XcodeGen不要）
3. Signing & Capabilities で Team を確認し、iCloud の Key-Value storage を有効化する
4. `open springsta.xcodeproj` → 実機かシミュレータで起動確認
5. 確認点：
- オンボーディング、問題（501問）・レッスン・統計・復習
- クイズの正誤表示、ハプティクス、コードの拡大と配色
- プレミアム購入と復元（Sandbox）
- 設定のプライバシーポリシー / サポートが https://www.givetex.org/apps/springsta/privacy/ と /support/ を開くこと
- iPad での表示（iPad 対応のためスクリーンショットも必要）
6. Product > Archive → Distribute（バージョン 1.0 / ビルド 1、Bundle ID `com.fumiakiMogi777.springsta`）

## 本人の作業として残っているもの
- App Store Connect でアプリ登録し、その番号を `AppConfig.swift` の `appStoreID` に入れてからビルド
- 課金アイテム `com.fumiakiMogi777.Springsta.premium`（非消耗型）を作成して 1.0 に含める
- プライバシー・サポートURL：アプリ内と申請の両方で GiveTeX の https://www.givetex.org/apps/springsta/privacy/ と /support/ を使う
- iCloud 同期を案内・有効化する場合、プライバシーポリシーへ iCloud 保存の一文を追記
- スクリーンショット（iPhone/iPad）
- 広告は使っていないため、テスト広告 ID の差し替えは不要
