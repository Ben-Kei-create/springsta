# Springsta — App Store メタデータ

申請時に App Store Connect へ貼り付ける原稿です。アプリ内リンクと揃えています。

## 基本情報

| 項目 | 値 |
| --- | --- |
| アプリ名（日本語） | Springsta |
| アプリ名（英語） | Springsta |
| サブタイトル（日本語） | Spring Bootをコードで学ぶ |
| Subtitle (English) | Learn Spring Boot by tracing code |
| Bundle ID | `com.fumiakiMogi777.springsta` |
| SKU | `springsta-ios` |
| バージョン | 1.0 |
| ビルド | 1 |
| プライマリカテゴリ | Education |
| セカンダリカテゴリ | Developer Tools |
| 年齢制限 | 4+ |
| 価格 | 無料（App内課金あり） |
| 対応デバイス | iPhone / iPad |
| 最低OS | iOS 17.0 |
| 著作権 | © 2026 GiveTex |

## キーワード

日本語（100文字以内）:

```
SpringBoot,Java,バックエンド,DI,JPA,Security,クイズ,プログラミング,学習,エラー読解
```

English:

```
SpringBoot,Java,backend,quiz,JPA,security,programming,learn,code,tracing
```

## プロモーションテキスト

日本語:

```
501問のコード問題と実行トレースで、Spring Boot 3.x の動きを画面上で追えます。基礎トラックは無料。実践トラックと総合演習は買い切りプレミアムです。
```

English:

```
Trace Spring Boot 3.x behavior with 501 code quizzes and step-by-step execution views. The foundation track is free. Practice track and mock exams unlock with a one-time premium purchase.
```

## 説明文（日本語）

```
Springstaは、Spring Boot 3.x を「コードの流れ」で理解するための独立した学習アプリです。

■ コードを読んで、動きを追う
問題ごとに Java / Spring Boot のコードを表示し、選択肢を選んだあとに解説を確認できます。「実行を追う」では、変数・コールスタック・ハイライト行をステップ送りで確認できます。

■ 基礎から実践まで
・基礎トラック: 起動、DI、Web API、設定、JPA など土台となる範囲
・実践トラック: Controller / Service / Repository を跨ぐ値の流れ、Security、テスト、運用、設計
収録問題は 501 問。用語集とレッスンで、問題の前後に知識を整理できます。

■ 続けやすい学習リズム
今日の目標問題数、連続学習日数、学習マップ、復習キュー、ブックマークを端末内に保存します。間違えた問題は復習からすぐ解き直せます。

■ 総合演習
実践力の確認用に、時間制限つきの総合演習を用意しています。提出後に採点し、間違い直しができます。

■ プレミアム（買い切り）
基礎トラックは無料で利用できます。実践トラック、実践の統計、総合演習は App 内課金「Springsta プレミアム」（非消耗型）で解放されます。購入の復元にも対応しています。

■ プライバシー
会員登録はありません。学習記録は端末内に保存します。開発者独自のサーバーへ学習データを送る機能はありません。詳細はプライバシーポリシーをご覧ください。

Springstaは独立した教育アプリです。Broadcom Inc. / VMware および Oracle とは提携・後援関係にありません。Spring、Spring Boot、Java は各権利者の商標です。
```

## Description (English)

```
Springsta is an independent study app for learning Spring Boot 3.x by tracing how code actually runs.

WHAT YOU CAN DO
• Read Java / Spring Boot snippets and answer focused questions
• Open a step-by-step execution trace with variables, call stack, and highlighted lines
• Study a foundation track covering startup, DI, web APIs, configuration, and JPA
• Unlock a practice track covering layered request flow, Security, testing, operations, and design
• Review 501 questions, a glossary, and short lessons
• Keep a daily goal, streak, activity map, review queue, and bookmarks on device
• Take timed mock exams, then retry missed questions

PREMIUM
The foundation track is free. The practice track, practice stats, and mock exams unlock with the non-consumable in-app purchase “Springsta Premium”. Restore Purchases is supported.

PRIVACY
No account is required. Study progress stays on device. The app does not send study data to a developer-operated server.

Springsta is an independent educational app and is not affiliated with or endorsed by Broadcom Inc. / VMware or Oracle. Spring, Spring Boot, and Java are trademarks of their respective owners.
```

## URL

| 項目 | URL |
| --- | --- |
| サポート URL | https://www.givetex.org/apps/springsta/support/ |
| プライバシーポリシー URL | https://www.givetex.org/apps/springsta/privacy/ |
| マーケティング URL | https://www.givetex.org/apps/springsta/support/ |

問い合わせ先（サポートページ記載）: contact[at]givetex.org（[at] を @ に置換）

## App 内課金

| 項目 | 値 |
| --- | --- |
| 参照名 | Springsta Premium |
| 製品 ID | `com.fumiakiMogi777.Springsta.premium` |
| 種類 | 非消耗型 |
| 表示名（日本語） | Springsta プレミアム |
| Display Name (English) | Springsta Premium |
| 説明（日本語） | 実践トラック、実践の統計、総合演習を解放します。 |
| Description (English) | Unlocks the practice track, practice stats, and mock exams. |

価格は App Store Connect で設定し、アプリは StoreKit の `displayPrice` を表示します。

## App Privacy チェックリスト

App Store Connect の「App のプライバシー」回答案です。

- トラッキング: なし
- 第三者広告: なし（AdMob / ATT / SKAdNetwork 未使用。テスト広告 ID の差し替え作業もなし）
- 開発者によるデータ収集: なし
  - 学習進捗は UserDefaults に端末内保存
  - 購入状態は StoreKit / Apple が処理
  - 任意の iCloud キーバリュー同期を使う場合も、データは利用者の iCloud に留まり、開発者は収集しない
- プライバシーマニフェスト: `PrivacyInfo.xcprivacy`
  - `NSPrivacyTracking` = false
  - Required Reason API: UserDefaults `CA92.1`
- 暗号化: `ITSAppUsesNonExemptEncryption` = NO（独自暗号なし。HTTPS / StoreKit の標準通信のみ）

公開中のプライバシーポリシーは「学習記録は端末内に保存」と記載しています。iCloud 同期を有効にする場合は、申請前にポリシーへ「利用者が iCloud にサインインしている場合、進捗が利用者の iCloud に保存されることがある」旨を追記してください。

## 審査メモ（App Review Notes）

```
Springsta is an independent educational app for studying Spring Boot 3.x. It is not affiliated with Broadcom/VMware or Oracle.

No login is required. Reviewers can use the foundation track immediately after onboarding.

Premium:
- Product ID: com.fumiakiMogi777.Springsta.premium (non-consumable)
- Free: foundation track quizzes, lessons, glossary, foundation stats
- Paid: practice track, practice stats, mock exams
- Restore Purchases is on the paywall and in Settings

The production build does not include ads, ATT prompts, or placeholder banners.

Support: https://www.givetex.org/apps/springsta/support/
Privacy: https://www.givetex.org/apps/springsta/privacy/

Please replace AppConfig.appStoreID (currently 0000000000) with the real App Store ID after the app record is created, then rebuild before sharing review links.
```

## スクリーンショット案

iPhone / iPad それぞれ:

1. 問題ホーム（今日の目標リング、連続日数、練習開始）
2. コード問題と正解フィードバック
3. 実行トレース（変数パネル）
4. 学習タブのレッスン一覧
5. 統計（学習マップと正答率）
6. プレミアム案内（審査用に機能差が分かること）

## 申請前に Mac で残る作業

1. App Store Connect でアプリと IAP を作成する
2. `AppConfig.appStoreID` を実際の数値 ID に更新する
3. Signing で iCloud（Key-Value storage）を有効化する（`springsta.entitlements`）
4. Sandbox で購入・復元を確認する
5. iPhone / iPad のスクリーンショットを撮る
6. 必要ならプライバシーポリシーへ iCloud 同期の一文を追記する
