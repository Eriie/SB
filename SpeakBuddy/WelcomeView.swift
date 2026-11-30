import SwiftUI

struct WelcomeViewModel {
    let onClose: () -> Void
    let onRegister: () -> Void
}

struct WelcomeView: View {
    let viewModel: WelcomeViewModel

    private static let designSize = CGSize(width: 390, height: 763)
    private static let maxScale: CGFloat = 1.5

    @State private var availableSize: CGSize?
    @State private var chartWidth = Chart.designSize.width

    @ScaledMetric(relativeTo: .largeTitle) private var titleSize: CGFloat = 36
    @ScaledMetric(relativeTo: .title3) private var subtitleSize: CGFloat = 20
    @ScaledMetric(relativeTo: .title) private var headlineSize: CGFloat = 30

    private func scale(for size: CGSize) -> CGFloat {
        min(
            size.width / Self.designSize.width,
            size.height / Self.designSize.height,
            Self.maxScale
        )
    }

    var body: some View {
        Color.clear
            .onGeometryChange(for: CGSize.self, of: \.size) { availableSize = $0 }
            .overlay {
                if let availableSize {
                    let scale = scale(for: availableSize)
                    content
                        .frame(maxWidth: Self.designSize.width)
                        .frame(width: availableSize.width / scale, height: availableSize.height / scale)
                        .scaleEffect(scale)
                }
            }
            .background { backgroundGradient }
            .overlay(alignment: .topTrailing) {
                closeButton
                    .padding(.top, 1)
                    .padding(.trailing, 15)
            }
            .foregroundStyle(Color(white: 0.17))
    }

    private var content: some View {
        VStack(spacing: 0) {
            welcomeTitle
                .padding(.top, 56)

            chart
                .padding(.horizontal, 47)
                .frame(maxHeight: .infinity, alignment: .bottom)

            levelUpMessage
                .padding(.top, 35)

            registrationButton
                .padding(.top, 32)
                .padding(.horizontal, 20)
        }
        .padding(.bottom, 20)
    }

    private var closeButton: some View {
        Button(action: viewModel.onClose) {
            Image(systemName: "xmark")
                .font(.system(size: 13, weight: .heavy))
                .frame(width: 38, height: 38)
                .background(.white, in: Circle())
                .shadow(color: .black.opacity(0.12), radius: 4, y: 2)
                .frame(width: 48, height: 48)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("閉じる")
    }

    private var welcomeTitle: some View {
        Text("Hello\nSpeakBUDDY")
            .font(.system(size: titleSize, weight: .bold))
            .lineSpacing(3)
            .multilineTextAlignment(.center)
            .fixedSize(horizontal: false, vertical: true)
            .accessibilityAddTraits(.isHeader)
    }

    private var chart: some View {
        Chart()
            .onGeometryChange(for: CGFloat.self, of: \.size.width) { chartWidth = $0 }
            .overlay(alignment: .topLeading) { mascot }
            .padding(.top, 30)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("英会話の上達イメージ。現在、3ヶ月、1年、2年と、学習を続けるにつれてレベルが上がります。")
    }

    private var mascot: some View {
        let scale = chartWidth / Chart.designSize.width
        return Image(decorative: "Protty")
            .resizable()
            .scaledToFit()
            .frame(width: 189 * scale)
            .offset(x: -24 * scale, y: -31 * scale)
    }

    private var levelUpMessage: some View {
        VStack(spacing: 5) {
            Text("スピークバディで")
                .font(.system(size: subtitleSize, weight: .bold))
            Text("レベルアップ")
                .font(.system(size: headlineSize, weight: .heavy))
                .foregroundStyle(Chart.barGradient)
        }
        .multilineTextAlignment(.center)
        .accessibilityElement(children: .combine)
    }

    private var registrationButton: some View {
        Button(action: viewModel.onRegister) {
            Text("プランに登録する")
                .font(.headline.bold())
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(minHeight: 56)
                .background(Color(red: 0.23, green: 0.65, blue: 0.99), in: Capsule())
                .overlay { Capsule().strokeBorder(.white, lineWidth: 1) }
                .shadow(color: .black.opacity(0.2), radius: 4, y: 2)
        }
        .buttonStyle(.plain)
    }

    private var backgroundGradient: some View {
        LinearGradient(colors: [Color(red: 0.83, green: 0.82, blue: 1), .white],
                       startPoint: .topLeading, endPoint: UnitPoint(x: 0.75, y: 0.75))
            .ignoresSafeArea()
    }
}

#Preview {
    WelcomeView(viewModel: WelcomeViewModel(onClose: {}, onRegister: {}))
}
