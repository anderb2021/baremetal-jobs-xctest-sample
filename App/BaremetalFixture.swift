import Algorithms
import SwiftUI

enum QueuePosition {
    static func displayNumber(forZeroBasedIndex index: Int) -> Int {
        index + 1
    }

    /// Display numbers for a queue, in groups. Uses `chunks(ofCount:)` from the
    /// swift-algorithms package, so this only builds if the package was downloaded.
    static func displayNumbers(forQueueLength length: Int, groupedBy size: Int) -> [[Int]] {
        (0..<length)
            .map { displayNumber(forZeroBasedIndex: $0) }
            .chunks(ofCount: size)
            .map { Array($0) }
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
