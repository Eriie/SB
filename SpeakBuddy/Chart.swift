import SwiftUI

struct Chart: View {
    private struct Column {
        let label: String
        let height: CGFloat
        let animationDelay: TimeInterval
    }

    static let designSize = CGSize(width: 296, height: 344)
    private static let barWidthFraction: CGFloat = 48.0 / 74
    private static let labelHeight: CGFloat = 16
    private static let labelSpacing: CGFloat = 6
    private static let barAreaHeight = designSize.height - labelHeight - labelSpacing

    private let columns = [
        Column(label: "現在", height: 67, animationDelay: 0.72),
        Column(label: "3ヶ月", height: 101, animationDelay: 0.85),
        Column(label: "1年", height: 220, animationDelay: 0.98),
        Column(label: "2年", height: 300, animationDelay: 1.11)
    ]
    static let barGradient = LinearGradient(
        colors: [Color(red: 0.35, green: 0.76, blue: 1), Color(red: 0.10, green: 0.56, blue: 1)],
        startPoint: .top, endPoint: .bottom
    )

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var expanded = false

    var body: some View {
        HStack(alignment: .bottom, spacing: 0) {
            ForEach(columns, id: \.label, content: columnView(for:))
        }
        .aspectRatio(Self.designSize.width / Self.designSize.height, contentMode: .fit)
        .onAppear { expanded = true }
    }

    private func columnView(for column: Column) -> some View {
        VStack(spacing: Self.labelSpacing) {
            Bar(
                heightFraction: expanded || reduceMotion ? column.height / Self.barAreaHeight : 0,
                widthFraction: Self.barWidthFraction
            )
            .fill(Self.barGradient)
            .animation(
                reduceMotion ? nil : .easeOut(duration: 0.62).delay(column.animationDelay),
                value: expanded
            )

            Text(column.label)
                .font(.system(size: 12, weight: .bold))
                .lineLimit(1)
                .minimumScaleFactor(0.6)
                .frame(height: Self.labelHeight)
        }
        .frame(minWidth: 0, maxWidth: .infinity)
    }
}


private struct Bar: Shape {
    var heightFraction: CGFloat
    let widthFraction: CGFloat

    var animatableData: CGFloat {
        get { heightFraction }
        set { heightFraction = newValue }
    }

    func path(in rect: CGRect) -> Path {
        let width = rect.width * widthFraction
        let height = rect.height * heightFraction
        let bar = CGRect(x: rect.midX - width / 2, y: rect.maxY - height, width: width, height: height)
        let radius = min(3, height)
        return UnevenRoundedRectangle(topLeadingRadius: radius, topTrailingRadius: radius).path(in: bar)
    }
}
