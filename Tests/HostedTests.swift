import XCTest
@testable import BaremetalFixture

/// This branch exists to show what a run reports when tests fail.
/// One test passes and two fail on purpose. `main` has only the passing test.
final class HostedTests: XCTestCase {
    func testFirstQueuePositionIsOne() {
        XCTAssertEqual(QueuePosition.displayNumber(forZeroBasedIndex: 0), 1,
                       "The first queued job should display position 1.")
    }

    func testSecondQueuePositionIsWrongOnPurpose() {
        XCTAssertEqual(QueuePosition.displayNumber(forZeroBasedIndex: 1), 3,
                       "Deliberate failure: the second queued job displays position 2, not 3.")
    }

    func testThirdQueuePositionIsWrongOnPurpose() {
        XCTAssertTrue(QueuePosition.displayNumber(forZeroBasedIndex: 2) > 10,
                      "Deliberate failure: the third queued job displays position 3.")
    }
}
