import SwiftUI

struct PassDetailView: View {
    let pass: WalletPass
    @ObservedObject var store: PassStore
    @Environment(\.dismiss) var dismiss
    @State private var showDeleteAlert = false

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                PassCardView(pass: pass)
                    .padding(.horizontal)

                if let code = pass.scannedCode {
                    VStack(spacing: 12) {
                        Text("Barcode / QR")
                            .font(.headline)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        if code.count < 20 {
                            Image(uiImage: generateQR(from: code))
                                .interpolation(.none)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 200, height: 200)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(16)
                        } else {
                            Text(code)
                                .font(.system(.caption, design: .monospaced))
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(12)
                        }
                    }
                    .padding(.horizontal)
                }

                VStack(spacing: 0) {
                    ForEach(pass.fields) { field in
                        HStack {
                            Text(field.label)
                                .foregroundColor(.secondary)
                            Spacer()
                            Text(field.value)
                                .fontWeight(.medium)
                        }
                        .padding()
                        .background(Color(.systemBackground))

                        if field.id != pass.fields.last?.id {
                            Divider().padding(.leading)
                        }
                    }
                }
                .cornerRadius(12)
                .padding(.horizontal)

                Button(role: .destructive, action: { showDeleteAlert = true }) {
                    Label("Διαγραφή Pass", systemImage: "trash")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(.systemRed).opacity(0.1))
                        .foregroundColor(.red)
                        .cornerRadius(12)
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .navigationTitle(pass.type.displayName)
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemGroupedBackground))
        .alert("Διαγραφή Pass", isPresented: $showDeleteAlert) {
            Button("Διαγραφή", role: .destructive) {
                store.delete(pass)
                dismiss()
            }
            Button("Ακύρωση", role: .cancel) {}
        } message: {
            Text("Είσαι σίγουρος; Αυτή η ενέργεια δεν αναιρείται.")
        }
    }

    func generateQR(from string: String) -> UIImage {
        let data = string.data(using: .ascii)
        if let filter = CIFilter(name: "CIQRCodeGenerator") {
            filter.setValue(data, forKey: "inputMessage")
            let transform = CGAffineTransform(scaleX: 10, y: 10)
            if let output = filter.outputImage?.transformed(by: transform) {
                return UIImage(ciImage: output)
            }
        }
        return UIImage()
    }
}
