import Foundation
import Combine

class PassStore: ObservableObject {
    @Published var passes: [WalletPass] = []

    private let saveKey = "wallet_passes"

    init() {
        load()
    }

    func add(_ pass: WalletPass) {
        passes.append(pass)
        save()
    }

    func delete(at offsets: IndexSet) {
        passes.remove(atOffsets: offsets)
        save()
    }

    func delete(_ pass: WalletPass) {
        passes.removeAll { $0.id == pass.id }
        save()
    }

    private func save() {
        if let encoded = try? JSONEncoder().encode(passes) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }

    private func load() {
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([WalletPass].self, from: data) {
            passes = decoded
        }
    }
}
