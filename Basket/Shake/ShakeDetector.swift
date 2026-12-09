import AppKit

class ShakeDetector {
    private var monitor: Any?
    private let dragPasteboard = NSPasteboard(name: .drag)
    private var dragChangeCount = 0
    private let analyzer = ShakeAnalyzer()

    var onShake: () -> Void = {  }

    func watch() {
        monitor = NSEvent.addGlobalMonitorForEvents(matching: [.leftMouseDragged, .leftMouseDown]) { [weak self] event in
            guard let self else { return }

            switch event.type {
                case .leftMouseDown:
                    dragChangeCount = dragPasteboard.changeCount
                    analyzer.reset()
                case .leftMouseDragged:
                    guard dragChangeCount != dragPasteboard.changeCount,
                        let urls = dragPasteboard.readObjects(
                            forClasses: [NSURL.self],
                            options: [.urlReadingFileURLsOnly: true]
                        ),
                        !urls.isEmpty
                    else { return }

                    if analyzer.analyze(with: event) { onShake() }
                default:
                    return
            }
        }
    }
}
