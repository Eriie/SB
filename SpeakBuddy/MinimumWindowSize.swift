import SwiftUI
import UIKit

extension View {
    func minimumWindowSize(_ size: CGSize) -> some View {
        background { MinimumWindowSize(size: size) }
    }
}

private struct MinimumWindowSize: UIViewRepresentable {
    let size: CGSize

    func makeUIView(context: Context) -> RestrictingView {
        RestrictingView(minimumSize: size)
    }

    func updateUIView(_ view: RestrictingView, context: Context) {
        view.minimumSize = size
    }

    final class RestrictingView: UIView {
        var minimumSize: CGSize {
            didSet { apply() }
        }

        init(minimumSize: CGSize) {
            self.minimumSize = minimumSize
            super.init(frame: .zero)
            isUserInteractionEnabled = false
        }

        @available(*, unavailable)
        required init?(coder: NSCoder) {
            fatalError("init(coder:) has not been implemented")
        }

        override func didMoveToWindow() {
            super.didMoveToWindow()
            apply()
        }

        private func apply() {
            window?.windowScene?.sizeRestrictions?.minimumSize = minimumSize
        }
    }
}
