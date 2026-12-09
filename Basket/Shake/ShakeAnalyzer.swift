import AppKit

class ShakeAnalyzer {
    private let minimumDistance: CGFloat  = 40
    private let requiredReversals = 3
    private let timeWindow: TimeInterval = 0.7

    private var anchorX: CGFloat?
    private var direction: CGFloat = 0

    private var reversalTimes: [TimeInterval] = []
    private var hasShaked = false

    func analyze(with event: NSEvent) -> Bool {
        guard !hasShaked else { return false }

        let x = event.locationInWindow.x

        guard let anchor = anchorX else {
            anchorX = x
            return false
        }

        let moved = x - anchor

        if direction == 0 {
            if abs(moved) >= minimumDistance {
                direction = moved > 0 ? 1 : -1
                anchorX = x
            }
            return false
        }

        if moved * direction > 0 {
            anchorX = x
        } else if abs(moved) >= minimumDistance {
            direction = -direction
            anchorX = x
            reversalTimes.append(event.timestamp)
        }

        reversalTimes.removeAll { event.timestamp - $0 > timeWindow }

        if reversalTimes.count > requiredReversals {
            hasShaked = true
            return true
        }
        return false
    }

    func reset() {
        hasShaked = false
        anchorX = 0
        direction = 0
    }
}
