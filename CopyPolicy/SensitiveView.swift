import SwiftUI
import UIKit

struct SensitiveView: View {
    @State private var cardNumber = "1234 5678 9012 3456"
    @State private var cvv = "123"
    @State private var iban = "ES12 3456 7890 1234 5678 9012"
    @Binding var hidden: Bool

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("Sensitive information")
                    .font(.largeTitle.bold())

                SensitiveCard(title: "IBAN",
                              primary: iban,
                              secondary: "Demo Bank",
                              icon: "building.columns.fill",
                              isSelectable: true)
                
                SensitiveCard(title: "Card",
                              primary: cardNumber,
                              secondary: "CVV \(cvv)",
                              icon: "creditcard.fill",
                              isSelectable: false)

                VStack(alignment: .leading, spacing: 8) {
                    Text("Safety measures:")
                        .font(.title3.bold())
                    Text("• Avoid sharing screenshots.\n• Enable Face ID for showing sensitive information.")
                    //Text("• Evita compartir capturas.\n• Activa Face ID para mostrar datos.\n• La app ocultará datos si detecta captura o si pasa a segundo plano.")
                        .foregroundStyle(.secondary)
                }

                Button {
                    // Ejemplo: regenerar/limpiar datos
                    cardNumber = "•••• •••• •••• ••••"
                    cvv = "•••"
                    iban = "ES•• •••• •••• •••• •••• ••••"
                } label: {
                    Label("Enmascarar manualmente", systemImage: "eye.trianglebadge.exclamationmark.fill")
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
            }
            .padding(24)
        }
        .background(LinearGradient(
            colors: [.black.opacity(0.03), .black.opacity(0.01)],
            startPoint: .top, endPoint: .bottom)
        )
        .onChange(of: hidden) { oldValue, newValue in
            cardNumber = "•••• •••• •••• ••••"
            cvv = "•••"
            iban = "ES•• •••• •••• •••• •••• ••••"
        }
    }
}