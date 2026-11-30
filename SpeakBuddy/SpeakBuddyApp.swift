import SwiftUI

@main
struct SpeakBuddyApp: App {
    var body: some Scene {
        WindowGroup {
            ExerciseView()
                .minimumWindowSize(CGSize(width: 320, height: 568))
                .preferredColorScheme(.light)
                .environment(\.locale, Locale(identifier: "ja"))
        }
    }
}

private struct ExerciseView: View {
    @State private var showsWelcome = false
    @State private var showsPlanInfo = false

    var body: some View {
        Button("紹介画面を表示") { showsWelcome = true }
            .buttonStyle(.borderedProminent)
            .onAppear { showsWelcome = true }
            .fullScreenCover(isPresented: $showsWelcome) {
                WelcomeView(viewModel: WelcomeViewModel(
                    onClose: { showsWelcome = false },
                    onRegister: { showsPlanInfo = true }
                ))
                .alert("プランに登録する", isPresented: $showsPlanInfo) {
                    Button("閉じる", role: .cancel) {}
                } message: {
                    Text("この画面はデモです。")
                }
            }
    }
}
