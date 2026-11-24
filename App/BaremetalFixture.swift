import SwiftUI

enum QueuePosition {
    static func displayNumber(forZeroBasedIndex index: Int) -> Int {
        index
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
