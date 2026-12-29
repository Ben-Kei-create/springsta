import StoreKit
import SwiftUI

struct PremiumPaywallView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var purchase = PurchaseManager.shared

    private let features: [(icon: String, color: Color, title: String, body: String)] = [
        ("graduationcap.fill", Color.jbAccentDeep, "総合演習", "実務想定・時間制限・採点付き"),
        ("star.fill", Color.jbAccent, "実践トラック", "設計・Security・運用まで解放"),
        ("chart.bar.fill", Color.jbAccentAlt, "実践統計", "正答率・弱点分野を可視化"),
        ("book.fill", Color.jbSuccess, "実践レッスン", "設計・テスト・運用のレッスンを解放"),
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                Color.jbBackground.ignoresSafeArea()

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: Spacing.lg) {
                        heroSection
                        featuresSection
                        purchaseSection
                        footerNote
                    }
                    .padding(Spacing.md)
                    .padding(.bottom, Spacing.xxl)
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 22))
                            .foregroundStyle(Color.jbSubtext)
                            .symbolRenderingMode(.hierarchical)
                    }
                    .buttonStyle(.plain)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
        .alert("購入エラー", isPresented: Binding(
            get: { purchase.purchaseError != nil },
            set: { if !$0 { purchase.clearPurchaseError() } }
        )) {
            Button("OK", role: .cancel) { purchase.clearPurchaseError() }
        } message: {
            Text(purchase.purchaseError ?? "")
        }
        .onChange(of: purchase.isPremium) { _, isPremium in
            if isPremium { dismiss() }
        }
    }

    // MARK: Hero

    private var heroSection: some View {
        VStack(spacing: Spacing.sm) {
            ZStack {
                Circle()
                    .fill(Color.jbAccent.opacity(0.15))
                    .frame(width: 80, height: 80)
                Image(systemName: "crown.fill")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundStyle(Color.jbAccent)
            }
            .padding(.top, Spacing.md)

            Text("Springsta プレミアム")
                .font(.system(size: 26, weight: .heavy))
                .foregroundStyle(Color.jbText)

            Text("実践トラックと総合演習を解放")
                .font(.system(size: 15))
                .foregroundStyle(Color.jbSubtext)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: Features

    private var featuresSection: some View {
        VStack(spacing: Spacing.xs) {
            ForEach(features, id: \.title) { f in
                HStack(spacing: Spacing.md) {
                    Image(systemName: f.icon)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(f.color)
                        .frame(width: 36, height: 36)
                        .background(Circle().fill(f.color.opacity(0.12)))

                    VStack(alignment: .leading, spacing: 2) {
                        Text(f.title)
                            .font(.system(size: 14, weight: .bold))
                            .foregroundStyle(Color.jbText)
                        Text(f.body)
                            .font(.system(size: 12))
                            .foregroundStyle(Color.jbSubtext)
                    }

                    Spacer()

                    Image(systemName: "checkmark")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(Color.jbSuccess)
                }
                .padding(Spacing.sm)
                .jbCard()
            }
        }
    }

    // MARK: Purchase

    private var purchaseSection: some View {
        VStack(spacing: Spacing.sm) {
            // Price display
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(purchase.product?.displayPrice ?? "App Storeで確認")
                    .font(.system(size: 36, weight: .heavy).monospacedDigit())
                    .foregroundStyle(Color.jbAccent)
                Text("買い切り")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.jbSubtext)
            }

            // Purchase button
            Button(action: {
                Task { await purchase.purchase() }
            }) {
                Group {
                    if purchase.isLoading {
                        ProgressView()
                            .tint(.white)
                    } else {
                        Text("購入する")
                            .font(.system(size: 17, weight: .bold))
                    }
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 54)
                .background(
                    RoundedRectangle(cornerRadius: Radius.md)
                        .fill(Color.jbAccent)
                )
            }
            .buttonStyle(.plain)
            .disabled(purchase.isLoading)

            // Restore button
            Button(action: {
                Task { await purchase.restorePurchases() }
            }) {
                Text("購入を復元する")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.jbSubtext)
                    .frame(height: 40)
            }
            .buttonStyle(.plain)
            .disabled(purchase.isLoading)
        }
        .padding(.top, Spacing.xs)
    }

    // MARK: Footer

    private var footerNote: some View {
        Text("購入は一度だけ。買い切り価格で永久にご利用いただけます。\nApp Store のアカウント規約が適用されます。\nSpringstaは独立した学習アプリであり、Broadcom / VMware および Oracle とは関係ありません。")
            .font(.system(size: 11))
            .foregroundStyle(Color.jbSubtext.opacity(0.7))
            .multilineTextAlignment(.center)
            .lineSpacing(3)
    }
}
