import SwiftUI

enum QueuePosition {
    static func displayNumber(forZeroBasedIndex index: Int) -> Int {
        index + 1
    }
}

@main
struct BaremetalFixtureApp: App {
    var body: some Scene {
        WindowGroup {
            Text("Queue position: \(QueuePosition.displayNumber(forZeroBasedIndex: 0))")
        }
    }
}

#error("BMJ_REHEARSAL_COMPILER_FAILURE")
