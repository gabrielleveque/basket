import AppKit

@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {
    var shelfWindow: NSWindow?

    private let shakeDetector = ShakeDetector()

    func applicationDidFinishLaunching(_ notification: Notification) {
        shakeDetector.onShake = showShelfPanel
        shakeDetector.watch()
    }

    func showShelfPanel() {
        if let shelfWindow, shelfWindow.isVisible { return }

        let shelfPanel = ShelfPanel()
        shelfWindow = shelfPanel

        shelfPanel.makeKeyAndOrderFront(nil)
        shelfPanel.makeKey()
    }
}
