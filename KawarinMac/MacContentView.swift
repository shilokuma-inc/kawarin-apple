import AppInfo
import SwiftUI

/// Mac 版の最初の画面。今はカメラ拡張の有効化だけを置く（アバターのプレビューは Phase 1 で足す）
struct MacContentView: View {
    let cameraExtension: CameraExtensionActivator

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Kawarin Camera")
                .font(.title2.bold())
            Text("Turn on the camera extension to use Kawarin as a camera in video call apps.")
                .foregroundStyle(.secondary)
            HStack {
                Button("Turn On Camera Extension") {
                    cameraExtension.activate()
                }
                Button("Turn Off") {
                    cameraExtension.deactivate()
                }
            }
            .disabled(cameraExtension.isBusy)
            Text(statusMessage)
                .font(.callout)
        }
        .padding(24)
        .frame(minWidth: 420, alignment: .leading)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .safeAreaInset(edge: .bottom) {
            // 設定やアプリ情報の画面ができるまでは、ウインドウのいちばん下に小さく出す。
            // 上の VStack に入れると幅が広がり、今の中央寄せのレイアウトが崩れるため、外に置く
            copyrightFooter
        }
    }

    /// このアプリの著作権表示と、無断で複製・改変・再配布できないことの説明
    private var copyrightFooter: some View {
        VStack(spacing: 2) {
            Text(verbatim: AppCopyright.notice)
                .accessibilityIdentifier("app_copyright")
            // swiftlint:disable:next line_length
            Text("The programs, artwork, and text in this app are protected by copyright. They may not be copied, modified, or redistributed without permission.")
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityIdentifier("app_copyright_description")
        }
        .font(.footnote)
        .foregroundStyle(.secondary)
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 24)
        .padding(.bottom, 12)
    }

    private var statusMessage: LocalizedStringKey {
        switch cameraExtension.status {
        case .idle:
            "The camera extension has not been turned on from this app yet."
        case .requesting:
            "Sending the request…"
        case .waitingForUserApproval:
            "Allow the extension in System Settings > General > Login Items & Extensions."
        case .activated:
            "The camera extension is on. Choose “Kawarin Camera” in your video call app."
        case .deactivated:
            "The camera extension is off."
        case .willCompleteAfterReboot:
            "The change will take effect after you restart your Mac."
        case .failed(let message):
            "Failed: \(message)"
        }
    }
}

#Preview {
    MacContentView(cameraExtension: CameraExtensionActivator())
}
