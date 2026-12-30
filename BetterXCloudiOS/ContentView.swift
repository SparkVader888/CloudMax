import SwiftUI
import UIKit
import WebKit

struct ContentView: View {
    @StateObject private var controllerMonitor = ControllerMonitor()
    @State private var webView: WKWebView?
    @State private var setupError: String?

    var body: some View {
        ZStack(alignment: .top) {
            if let setupError {
                VStack(spacing: 12) {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.largeTitle)
                    Text("App setup problem")
                        .font(.headline)
                    Text(setupError)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.secondary)
                }
                .padding(24)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(.black)
            } else {
                XboxCloudWebView(webView: $webView, setupError: $setupError)
                    .ignoresSafeArea()
            }

            if setupError == nil {
                controlBar
            }
        }
        .background(.black)
        .preferredColorScheme(.dark)
        .onAppear {
            UIApplication.shared.isIdleTimerDisabled = true
        }
        .onDisappear {
            UIApplication.shared.isIdleTimerDisabled = false
        }
    }

    private var controlBar: some View {
        HStack(spacing: 16) {
            Button {
                webView?.goBack()
            } label: {
                Image(systemName: "chevron.backward")
            }
            .accessibilityLabel("Go back")

            Button {
                webView?.reload()
            } label: {
                Image(systemName: "arrow.clockwise")
            }
            .accessibilityLabel("Reload")

            Spacer(minLength: 8)

            Label(
                controllerMonitor.controllerName ?? "Connect a controller",
                systemImage: controllerMonitor.controllerName == nil
                    ? "gamecontroller"
                    : "gamecontroller.fill"
            )
            .font(.caption)
            .lineLimit(1)
            .minimumScaleFactor(0.75)
            .accessibilityLabel(
                controllerMonitor.controllerName.map { "Controller connected: \($0)" }
                    ?? "No controller detected"
            )
        }
        .font(.system(size: 17, weight: .semibold))
        .foregroundStyle(.white)
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(.ultraThinMaterial, in: Capsule())
        .padding(.horizontal, 12)
        .padding(.top, 8)
    }
}
