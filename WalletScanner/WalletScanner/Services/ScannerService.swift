import AVFoundation
import SwiftUI

class ScannerCoordinator: NSObject, AVCaptureMetadataOutputObjectsDelegate {
    var onCodeScanned: ((String) -> Void)?

    func metadataOutput(_ output: AVCaptureMetadataOutput,
                        didOutput metadataObjects: [AVMetadataObject],
                        from connection: AVCaptureConnection) {
        if let object = metadataObjects.first as? AVMetadataMachineReadableCodeObject,
           let code = object.stringValue {
            DispatchQueue.main.async {
                self.onCodeScanned?(code)
            }
        }
    }
}

struct ScannerView: UIViewRepresentable {
    var onCodeScanned: (String) -> Void

    func makeCoordinator() -> ScannerCoordinator {
        let coordinator = ScannerCoordinator()
        coordinator.onCodeScanned = onCodeScanned
        return coordinator
    }

    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        guard let device = AVCaptureDevice.default(for: .video),
              let input = try? AVCaptureDeviceInput(device: device) else {
            return view
        }

        let session = AVCaptureSession()
        session.addInput(input)

        let output = AVCaptureMetadataOutput()
        session.addOutput(output)
        output.setMetadataObjectsDelegate(context.coordinator, queue: .main)
        output.metadataObjectTypes = [.qr, .pdf417, .code128, .code39, .ean13, .dataMatrix]

        let preview = AVCaptureVideoPreviewLayer(session: session)
        preview.videoGravity = .resizeAspectFill
        preview.frame = UIScreen.main.bounds
        view.layer.addSublayer(preview)

        DispatchQueue.global(qos: .background).async {
            session.startRunning()
        }

        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {}
}
