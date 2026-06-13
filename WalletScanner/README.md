# Wallet Scanner App 🎫

Personal iOS app για να σκανάρεις και να αποθηκεύεις passes στο iPhone σου.

## Τι κάνει
- Σκανάρει barcodes και QR codes με την κάμερα
- Αποθηκεύει Κάρτα Μετρό, Δίπλωμα, Διαβατήριο και custom passes
- Εμφανίζει τα passes σαν κάρτες όπως το Apple Wallet
- Αποθηκεύει όλα τοπικά στο iPhone σου (κανένα cloud)

## Πώς να το ανοίξεις στο Xcode

### Βήμα 1 — Άνοιξε το Xcode
Κατέβασε το Xcode από το App Store αν δεν το έχεις.

### Βήμα 2 — Δημιούργησε νέο project
1. Άνοιξε Xcode → **File → New → Project**
2. Επίλεξε **iOS → App**
3. Όνομα: `WalletScanner`
4. Interface: **SwiftUI**
5. Language: **Swift**
6. Αποθήκευσέ το

### Βήμα 3 — Αντέγραψε τα αρχεία
Αντιγράψε τα παρακάτω αρχεία στο project σου:
- `WalletScannerApp.swift` → αντικατέστησε το υπάρχον
- `Models/PassModel.swift` → νέο αρχείο
- `Services/PassStore.swift` → νέο αρχείο  
- `Services/ScannerService.swift` → νέο αρχείο
- `Views/ContentView.swift` → αντικατέστησε το υπάρχον
- `Views/PassCardView.swift` → νέο αρχείο
- `Views/AddPassView.swift` → νέο αρχείο
- `Views/PassDetailView.swift` → νέο αρχείο

### Βήμα 4 — Info.plist
Στο `Info.plist` του project σου πρόσθεσε:
- Key: `NSCameraUsageDescription`
- Value: `Χρειαζόμαστε πρόσβαση στην κάμερα για να σκανάρουμε barcodes`

### Βήμα 5 — Τρέξε στο iPhone σου
1. Συνδέσου το iPhone με USB
2. Επίλεξε το iPhone σου στο Xcode (πάνω αριστερά)
3. Πάτα **▶ Run** (CMD+R)
4. Αν σου ζητήσει "Trust this computer" στο iPhone → πάτα Trust

## Δομή αρχείων
```
WalletScanner/
├── WalletScannerApp.swift      # Entry point
├── Models/
│   └── PassModel.swift         # Pass data model
├── Services/
│   ├── PassStore.swift         # Αποθήκευση passes
│   └── ScannerService.swift    # Κάμερα & scanner
└── Views/
    ├── ContentView.swift       # Κεντρική οθόνη
    ├── PassCardView.swift      # Κάρτα pass
    ├── AddPassView.swift       # Προσθήκη νέου pass
    └── PassDetailView.swift    # Λεπτομέρειες pass
```

## Σημείωση
Αυτό το app είναι για προσωπική χρήση μόνο. Τα passes που δημιουργείς ΔΕΝ
αντικαθιστούν τα επίσημα έγγραφα — είναι αναφορά για προσωπική χρήση.
