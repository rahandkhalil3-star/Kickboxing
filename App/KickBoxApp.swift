import SwiftUI
import WebKit

@main
struct KickBoxApp: App {
    var body: some Scene {
        WindowGroup {
            WebView(url: URL(string: "https://kickbox.us.ci/admin")!)
                .ignoresSafeArea()
        }
    }
}

struct WebView: UIViewRepresentable {
    let url: URL
    func makeUIView(context: Context) -> WKWebView {
        let web = WKWebView()
        web.allowsBackForwardNavigationGestures = true
        web.load(URLRequest(url: url))
        return web
    }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
