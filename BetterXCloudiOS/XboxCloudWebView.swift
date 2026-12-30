import SwiftUI
import WebKit

struct XboxCloudWebView: UIViewRepresentable {
    @Binding var webView: WKWebView?
    @Binding var setupError: String?

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []

        let contentController = WKUserContentController()
        do {
            guard let scriptURL = Bundle.main.url(
                forResource: "BetterXCloud",
                withExtension: "js"
            ) else {
                throw ScriptLoadError.missingResource
            }
            let source = try String(contentsOf: scriptURL, encoding: .utf8)
            contentController.addUserScript(
                WKUserScript(
                    source: source,
                    injectionTime: .atDocumentStart,
                    forMainFrameOnly: false
                )
            )
        } catch {
            setupError = "Could not load the bundled Better xCloud script: \(error.localizedDescription)"
        }
        configuration.userContentController = contentController

        let view = WKWebView(frame: .zero, configuration: configuration)
        view.isOpaque = false
        view.backgroundColor = .black
        view.scrollView.backgroundColor = .black
        view.allowsBackForwardNavigationGestures = true
        view.navigationDelegate = context.coordinator
        webView = view

        if setupError == nil, let url = URL(string: "https://www.xbox.com/play") {
            view.load(URLRequest(url: url))
        }
        return view
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    private enum ScriptLoadError: LocalizedError {
        case missingResource

        var errorDescription: String? {
            "BetterXCloud.js is missing from the app bundle."
        }
    }

    final class Coordinator: NSObject, WKNavigationDelegate {
        func webView(
            _ webView: WKWebView,
            decidePolicyFor navigationAction: WKNavigationAction,
            decisionHandler: @escaping (WKNavigationActionPolicy) -> Void
        ) {
            guard navigationAction.targetFrame == nil else {
                decisionHandler(.allow)
                return
            }

            if let requestURL = navigationAction.request.url {
                webView.load(URLRequest(url: requestURL))
            }
            decisionHandler(.cancel)
        }
    }
}
