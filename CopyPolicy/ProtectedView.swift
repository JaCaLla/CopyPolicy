import SwiftUI
import UIKit

struct ProtectedView<Content: View>: View {
    @State private var isCaptured = UIScreen.main.isCaptured
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
            .blur(radius: isCaptured ? 25 : 0)
            .overlay {
                if isCaptured {
                    ZStack {
                        Color.black.opacity(0.65).ignoresSafeArea()
                        VStack(spacing: 12) {
                            Image(systemName: "lock.fill")
                                .font(.system(size: 32, weight: .bold))
                            Text("Contenido oculto mientras la pantalla está siendo capturada")
                                .multilineTextAlignment(.center)
                                .font(.headline)
                                .padding(.horizontal)
                        }
                        .foregroundColor(.white)
                    }
                    .accessibilityHidden(true)
                }
            }
            .onReceive(NotificationCenter.default.publisher(
                for: UIScreen.capturedDidChangeNotification)) { _ in
                    isCaptured = UIScreen.main.isCaptured
                }
    }
}