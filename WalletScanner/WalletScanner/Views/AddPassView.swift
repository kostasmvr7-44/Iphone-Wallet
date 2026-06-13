import SwiftUI

struct AddPassView: View {
    @ObservedObject var store: PassStore
    @Environment(\.dismiss) var dismiss

    @State private var selectedType: PassType = .metro
    @State private var holderName = ""
    @State private var expiryDate = ""
    @State private var scannedCode: String? = nil
    @State private var showScanner = false
    @State private var customFields: [PassField] = []
    @State private var newFieldLabel = ""
    @State private var newFieldValue = ""

    var defaultFields: [PassField] {
        switch selectedType {
        case .metro:
            return [
                PassField(label: "Αρ. Κάρτας", value: ""),
                PassField(label: "Υπόλοιπο", value: "")
            ]
        case .driverLicense:
            return [
                PassField(label: "Αρ. Διπλώματος", value: ""),
                PassField(label: "Κατηγορία", value: "B")
            ]
        case .passport:
            return [
                PassField(label: "Αρ. Διαβατηρίου", value: ""),
                PassField(label: "Εθνικότητα", value: "Ελληνική")
            ]
        case .custom:
            return []
        }
    }

    @State private var fields: [PassField] = []

    var body: some View {
        NavigationView {
            Form {
                Section("Τύπος Pass") {
                    Picker("Τύπος", selection: $selectedType) {
                        ForEach(PassType.allCases, id: \.self) { type in
                            Label(type.displayName, systemImage: type.icon)
                                .tag(type)
                        }
                    }
                    .pickerStyle(.menu)
                    .onChange(of: selectedType) { _ in
                        fields = defaultFields
                    }
                }

                Section("Στοιχεία") {
                    TextField("Ονοματεπώνυμο", text: $holderName)
                    TextField("Ημερομηνία Λήξης (πχ 12/2026)", text: $expiryDate)
                }

                Section("Πεδία") {
                    ForEach($fields) { $field in
                        HStack {
                            Text(field.label)
                                .foregroundColor(.secondary)
                                .frame(width: 120, alignment: .leading)
                            TextField("Τιμή", text: $field.value)
                        }
                    }
                }

                Section("Σκανάρισμα Barcode / QR") {
                    if let code = scannedCode {
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                            Text("Σκανάρθηκε!")
                                .fontWeight(.medium)
                            Spacer()
                            Text(code.prefix(20) + (code.count > 20 ? "..." : ""))
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Button("Σκανάρισε ξανά") {
                            showScanner = true
                        }
                    } else {
                        Button(action: { showScanner = true }) {
                            Label("Σκανάρισε Barcode / QR Code", systemImage: "qrcode.viewfinder")
                        }
                    }
                }
            }
            .navigationTitle("Νέο Pass")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Ακύρωση") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Αποθήκευση") {
                        savePass()
                    }
                    .disabled(holderName.isEmpty)
                }
            }
            .sheet(isPresented: $showScanner) {
                ScannerSheet(onScanned: { code in
                    scannedCode = code
                    showScanner = false
                })
            }
            .onAppear {
                fields = defaultFields
            }
        }
    }

    func savePass() {
        let pass = WalletPass(
            type: selectedType,
            holderName: holderName.uppercased(),
            fields: fields.filter { !$0.value.isEmpty },
            scannedCode: scannedCode,
            expiryDate: expiryDate.isEmpty ? nil : expiryDate
        )
        store.add(pass)
        dismiss()
    }
}

struct ScannerSheet: View {
    var onScanned: (String) -> Void
    @Environment(\.dismiss) var dismiss
    @State private var hasScanned = false

    var body: some View {
        ZStack {
            ScannerView { code in
                guard !hasScanned else { return }
                hasScanned = true
                onScanned(code)
            }

            VStack {
                HStack {
                    Spacer()
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title)
                            .foregroundColor(.white)
                            .padding()
                    }
                }
                Spacer()
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.white, lineWidth: 2)
                    .frame(width: 260, height: 260)
                Spacer()
                Text("Στόχευσε το barcode ή QR code")
                    .foregroundColor(.white)
                    .font(.subheadline)
                    .padding(.bottom, 40)
            }
        }
        .ignoresSafeArea()
    }
}
