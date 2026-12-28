import SwiftUI

/// 空状態・完了状態を共通のカードで表示する。
struct EmptyStateView: View {
    let icon: String
    let title: String
    var message: String? = nil
    var tint: Color = Color.jbAccent
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil
    var showsCard: Bool = true

    var body: some View {
        VStack(spacing: Spacing.sm) {
            Image(systemName: icon)
                .font(.system(size: 28, weight: .semibold))
                .foregroundStyle(tint)
                .frame(width: 56, height: 56)
                .background(Circle().fill(tint.opacity(0.12)))

            Text(title)
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(Color.jbText)
                .multilineTextAlignment(.center)

            if let message {
                Text(message)
                    .font(.system(size: 13))
                    .foregroundStyle(Color.jbSubtext)
                    .multilineTextAlignment(.center)
                    .lineSpacing(3)
            }

            if let actionTitle, let action {
                Button(action: action) {
                    Text(actionTitle)
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, Spacing.lg)
                        .frame(height: 40)
                        .background(Capsule().fill(tint))
                }
                .buttonStyle(.jbScaled)
                .padding(.top, Spacing.xs)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Spacing.lg)
        .padding(.horizontal, Spacing.md)
        .modifier(EmptyStateCardModifier(enabled: showsCard))
        .accessibilityElement(children: .combine)
    }
}

private struct EmptyStateCardModifier: ViewModifier {
    let enabled: Bool

    func body(content: Content) -> some View {
        if enabled {
            content.jbCard()
        } else {
            content
        }
    }
}
