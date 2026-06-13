import SwiftUI

struct PassCardView: View {
    let pass: WalletPass

    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 20)
                .fill(pass.type.color)
                .frame(height: 180)

            Image(systemName: pass.type.icon)
                .font(.system(size: 80))
                .foregroundColor(.white.opacity(0.12))
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                .padding()

            VStack(alignment: .leading, spacing: 8) {
                Text(pass.type.displayName.uppercased())
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.white.opacity(0.75))
                    .tracking(1.5)

                Text(pass.holderName)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)

                Spacer()

                HStack {
                    ForEach(pass.fields.prefix(2)) { field in
                        VStack(alignment: .leading, spacing: 2) {
                            Text(field.label.uppercased())
                                .font(.system(size: 9))
                                .foregroundColor(.white.opacity(0.65))
                                .tracking(1)
                            Text(field.value)
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundColor(.white)
                        }
                        if field.id != pass.fields.prefix(2).last?.id {
                            Spacer()
                        }
                    }
                    Spacer()
                    if let expiry = pass.expiryDate {
                        VStack(alignment: .trailing, spacing: 2) {
                            Text("ΛΗΞΗ")
                                .font(.system(size: 9))
                                .foregroundColor(.white.opacity(0.65))
                                .tracking(1)
                            Text(expiry)
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundColor(.white)
                        }
                    }
                }

                if pass.scannedCode != nil {
                    HStack(spacing: 4) {
                        Image(systemName: "wave.3.right")
                            .font(.caption)
                        Text("NFC Ready")
                            .font(.caption)
                    }
                    .foregroundColor(.white.opacity(0.75))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(.white.opacity(0.2))
                    .cornerRadius(20)
                }
            }
            .padding(20)
        }
        .shadow(color: pass.type.color.opacity(0.4), radius: 12, x: 0, y: 6)
    }
}
