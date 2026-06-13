import SwiftUI

struct ContentView: View {
    @StateObject private var store = PassStore()
    @State private var showAddPass = false

    var body: some View {
        NavigationView {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()

                if store.passes.isEmpty {
                    EmptyWalletView()
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(store.passes) { pass in
                                NavigationLink(destination: PassDetailView(pass: pass, store: store)) {
                                    PassCardView(pass: pass)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Wallet μου")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showAddPass = true }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                }
            }
            .sheet(isPresented: $showAddPass) {
                AddPassView(store: store)
            }
        }
    }
}

struct EmptyWalletView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "wallet.pass")
                .font(.system(size: 64))
                .foregroundColor(.secondary)
            Text("Δεν έχεις passes ακόμα")
                .font(.title3)
                .fontWeight(.medium)
            Text("Πάτα + για να σκανάρεις ή να προσθέσεις ένα pass")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
    }
}
