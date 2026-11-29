import SwiftUI

public struct PrimaryButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled
    @ScaledMetric(relativeTo: .body) private var fontSize: CGFloat = 16

    public init() { }
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(minHeight: 44)
            .contentShape(Rectangle())
            .background(DesignSystemAsset.ddAccentFill.swiftUIColor)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 16.0))
            .font(DesignSystemFontFamily.Pretendard.bold.swiftUIFont(size: fontSize))
            .opacity(isEnabled && !configuration.isPressed ? 1 : 0.5)
    }
}

public struct SecondaryButtonStyle: ButtonStyle {
    public init() { }
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(12)
            .frame(minHeight: 44)
            .contentShape(Rectangle())
            .background(DesignSystemAsset.ddAccentFill.swiftUIColor)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 10.0))
            .font(.subheadline)
            .opacity(configuration.isPressed ? 0.4 : 1.0)
    }
}

public struct ComposeButtonStyle: ButtonStyle {
    public init() { }
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.horizontal, 34)
            .padding(.vertical, 12)
            .frame(minHeight: 44)
            .contentShape(Rectangle())
            .background(DesignSystemAsset.ddAccentFill.swiftUIColor)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 5))
            .font(.footnote)
            .opacity(configuration.isPressed ? 0.4 : 1.0)
    }
}

public struct PauseButtonStyle: ButtonStyle {
    private let colorScheme: ColorScheme?
    public init(colorScheme: ColorScheme? = nil) {
        self.colorScheme = colorScheme
    }
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.horizontal, 34)
            .padding(.vertical, 12)
            .frame(minHeight: 44)
            .contentShape(Rectangle())
            .background(DesignSystemAsset.ddTernaryBackground.swiftUIColor)
            .foregroundStyle(DesignSystemAsset.ddAccent.swiftUIColor)
            .clipShape(RoundedRectangle(cornerRadius: 5))
            .font(.footnote)
            .overlay {
                RoundedRectangle(cornerRadius: 5)
                    .stroke(
                        colorScheme == .dark
                        ? DesignSystemAsset.ddSecondary.swiftUIColor
                        : DesignSystemAsset.ddAccent.swiftUIColor
                    )
            }
            .opacity(configuration.isPressed ? 0.4 : 1.0)
    }
}

public struct ToolbarPrimaryButtonStyle: ButtonStyle {
    public init() {}
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(8)
            .frame(minHeight: 44)
            .contentShape(Rectangle())
            .background(DesignSystemAsset.ddAccentFill.swiftUIColor)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 10.0))
            .font(.footnote)
            .opacity(configuration.isPressed ? 0.4 : 1.0)
    }
}
