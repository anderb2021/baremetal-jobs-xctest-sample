import XCTest
@testable import BaremetalFixture

final class HostedTests: XCTestCase {
    func testFirstQueuePositionIsOne() {
        XCTAssertEqual(QueuePosition.displayNumber(forZeroBasedIndex: 0), 1,
                       "The first queued job should display position 1.")
    }

    func testQueueIsGroupedUsingTheSwiftPackage() {
        XCTAssertEqual(QueuePosition.displayNumbers(forQueueLength: 5, groupedBy: 2),
                       [[1, 2], [3, 4], [5]],
                       "Five queued jobs in pairs should be 1-2, 3-4 and 5.")
    }
}
