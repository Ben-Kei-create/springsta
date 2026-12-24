# Springsta（Spring Boot 学習） — 申請前チェック

状態: 申請直前の準備まで（2026-12-24, Claude）。**このブランチはまだXcodeでビルドしていません。**

## このブランチで直したこと
- AppConfig.swift の appStoreID に Javasta の番号（6774210087）が入っていて、共有リンクが Javasta のページを指していたので、仮の 0000000000 に戻した（デバッグの申請チェック画面で警告が出る状態）
- 仮アプリアイコン（1024px）と PrivacyInfo.xcprivacy（UserDefaults 利用の申告つき）を追加
- 表示名 Springsta・カテゴリ教育・暗号化申告 NO を追加

## Xcodeでのビルド手順
1. `git clone https://github.com/Ben-Kei-create/springsta.git && cd springsta && git checkout claude/submission-prep`（既にあるなら `git fetch && git checkout claude/submission-prep`）
2. Xcodeで直接開けます（XcodeGen不要）
3. `open springsta.xcodeproj` → 実機かシミュレータで起動確認
4. 確認点：
- 問題（501問）・レッスン・統計
- プレミアム購入と復元（Sandbox）
- デバッグ実行で 設定 > 申請チェック の警告が appStoreID だけになっているか
- iPadでの表示（iPad対応ONのため、iPadのスクリーンショットも必要）
5. Product > Archive → Distribute（バージョン 1.0 / ビルド 1、Bundle ID `com.fumiakiMogi777.springsta`）

## 本人の作業として残っているもの
- App Store Connect でアプリ登録し、その番号を AppConfig.swift の appStoreID に入れてからビルド
- 課金アイテム com.fumiakiMogi777.Springsta.premium（非消耗型）を作成して 1.0 に含める
- プライバシー・サポートURLが ben-kei-create.github.io/springsta/ を指している。GitHub Pages が有効でなければ GiveTeX に揃える（案は別ブランチ）
- スクリーンショット（iPhone/iPad）
- アイコンは仮
