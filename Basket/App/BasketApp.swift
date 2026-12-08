import SwiftUI

@main
struct BasketApp: App {
    var body: some Scene {
        MenuBarExtra("Basket", image: "MenuBarIcon") {
            Button("Quit", systemImage: "power") {
                NSApplication.shared.terminate(nil)
            }
            .labelStyle(.titleAndIcon)
        }
    }
}
