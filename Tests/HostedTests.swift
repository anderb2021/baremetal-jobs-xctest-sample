import XCTest
@testable import BaremetalFixture

final class HostedTests: XCTestCase {
    func testFirstQueuePositionIsOne() {
        XCTAssertEqual(QueuePosition.displayNumber(forZeroBasedIndex: 0), 1,
                       "The first queued job should display position 1.")
    }
}
