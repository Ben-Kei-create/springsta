import Foundation

/// App-wide constants for App Store submission and external links.
///
/// Centralises every string that would otherwise be scattered across
/// `SettingsView`, `QuizView`, `SpringstaShare`, etc.  Update the values
/// here once and every call-site benefits automatically.
enum AppConfig {
    // MARK: - Contact / Support

    /// Developer contact email — used in feedback mailto links.
    static let supportEmail = "fsmall.worldm@gmail.com"

    // MARK: - App Store

    /// App Store numeric identifier (replace with actual ID after first submission).
    /// Used to build the review URL and the invite share-text.
    static let appStoreID = "0000000000"  // App Store Connect で Springsta を登録したらその番号に（Javasta の番号が入っていた）

    /// Deep-link to the App Store product page.
    static let appStoreURL: URL = URL(string: "https://apps.apple.com/app/id\(appStoreID)")!

    /// Deep-link directly to the "Write a Review" sheet.
    static let appStoreReviewURL: URL = URL(string: "https://apps.apple.com/app/id\(appStoreID)?action=write-review")!

    // MARK: - Legal / Privacy

    /// Public-facing privacy policy URL.
    /// Host a Markdown / HTML page (e.g. GitHub Pages) before submitting to the store.
    static let privacyPolicyURL = URL(string: "https://www.givetex.org/apps/springsta/privacy/")!

    /// App support page URL — shown in App Store listing and required by Apple.
    static let supportURL = URL(string: "https://www.givetex.org/apps/springsta/support/")!

    /// Trademark-safe disclaimer used in Settings, paywall, and store copy.
    static let trademarkDisclaimer = "Springstaは独立した教育アプリです。Broadcom / VMware および Oracle とは提携・後援関係にありません。Spring、Spring Boot、Java は各権利者の商標です。"
}
