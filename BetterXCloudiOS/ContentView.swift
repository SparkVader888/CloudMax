import SwiftUI
import UIKit
import WebKit

struct ContentView: View {
    @State private var webView: WKWebView?
    @State private var setupError: String?

    var body: some View {
        Group {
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
        }
        .background(.black)
        .preferredColorScheme(.dark)
        .statusBarHidden(setupError == nil)
        .onAppear {
            UIApplication.shared.isIdleTimerDisabled = true
        }
        .onDisappear {
            UIApplication.shared.isIdleTimerDisabled = false
        }
    }
}
