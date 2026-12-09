import AppKit
import SwiftUI

class ShelfPanel: NSPanel {
    init() {
        super.init(
            contentRect: .zero,
            styleMask: [.borderless, .nonactivatingPanel],
            backing: .buffered,
            defer: true
        )

        setupWindow()
        setupContentView()
    }

    private func setupWindow() {
        backgroundColor = .clear
        isOpaque = false
        hasShadow = false
        level = .floating
        isMovableByWindowBackground = true
        titlebarAppearsTransparent = true
        titleVisibility = .hidden
        isReleasedWhenClosed = false

        collectionBehavior = [
            .canJoinAllSpaces,
            .stationary
        ]
    }

    private func setupContentView() {
        let shelfView = ShelfView { [weak self] in
            self?.close()
        }

        let hostingView = NSHostingView(rootView: shelfView)
        self.contentView = hostingView

        hostingView.setFrameSize(hostingView.fittingSize)

        if let screen = NSScreen.main {

            let screenFrame = screen.visibleFrame
            let xPosition = screenFrame.maxX / 2
            let yPosition = screenFrame.maxY / 2

            setFrameOrigin(NSPoint(x: xPosition, y: yPosition))
            setContentSize(hostingView.frame.size)
        }
    }
}
