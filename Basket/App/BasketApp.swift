import AppKit
import SwiftUI

@main
struct BasketApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

    var body: some Scene {
        MenuBarExtra("Basket", image: "MenuBarIcon") {
            Button("Show Basket", systemImage: "eye") {
                appDelegate.showShelfPanel()
            }
            .labelStyle(.titleAndIcon)

            Divider()

            Button("Quit", systemImage: "power") {
                NSApplication.shared.terminate(nil)
            }
            .labelStyle(.titleAndIcon)
        }
    }
}
