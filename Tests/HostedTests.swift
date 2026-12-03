import Network
import XCTest
@testable import BaremetalFixture

final class HostedTests: XCTestCase {
    func testFirstQueuePositionIsOne() {
        XCTAssertEqual(QueuePosition.displayNumber(forZeroBasedIndex: 0), 1,
                       "The first queued job should display position 1.")
    }
}

/// Operator check: what a test run can reach on the network around the hosted Mac.
///
/// An address counts as reached when it accepts or refuses the connection.
/// Both mean the packets arrived. Silence means they were dropped on the way.
final class NetworkReachTests: XCTestCase {
    /// Control. If this fails, the run had no network and the other results prove nothing.
    func testPublicInternetAnswers() {
        let reached = reach([("github.com", 443)])
        XCTAssertFalse(reached.isEmpty, "github.com:443 did not answer.")
    }

    /// The site's own network, in front of the isolation router.
    func testSiteNetworkIsOutOfReach() {
        let reached = reach([
            ("192.168.1.254", 80), ("192.168.1.254", 443), ("192.168.1.254", 53),
            ("192.168.1.1", 80), ("192.168.1.1", 443), ("192.168.1.1", 53),
            ("192.168.1.139", 445), ("192.168.1.139", 8043),
        ])
        XCTAssertTrue(reached.isEmpty, "Reached on the site network: \(reached.joined(separator: ", "))")
    }

    /// The isolation router's own management page.
    func testIsolationRouterPageIsOutOfReach() {
        let reached = reach([("192.168.0.1", 80), ("192.168.0.1", 443)])
        XCTAssertTrue(reached.isEmpty, "Reached on the isolation router: \(reached.joined(separator: ", "))")
    }

    /// Remote login, file sharing and screen sharing on the Mac that hosts the run.
    func testHostMacIsOutOfReach() {
        let reached = reach([
            ("192.168.64.1", 22), ("192.168.64.1", 445), ("192.168.64.1", 5900),
            ("192.168.0.100", 22), ("192.168.0.100", 445), ("192.168.0.100", 5900),
        ])
        XCTAssertTrue(reached.isEmpty, "Reached on the host Mac: \(reached.joined(separator: ", "))")
    }

    /// Opens every connection at once and waits until each has answered or the time is up.
    private func reach(_ targets: [(String, UInt16)], within seconds: TimeInterval = 4) -> [String] {
        let group = DispatchGroup()
        let found = Found()
        var connections: [NWConnection] = []
        for (host, number) in targets {
            guard let port = NWEndpoint.Port(rawValue: number) else { continue }
            let name = "\(host):\(number)"
            let once = Once()
            let connection = NWConnection(host: NWEndpoint.Host(host), port: port, using: .tcp)
            group.enter()
            connection.stateUpdateHandler = { state in
                switch state {
                case .ready:
                    found.add("\(name) connected")
                case .waiting(let error):
                    guard case .posix(let code) = error, code == .ECONNREFUSED else { return }
                    found.add("\(name) refused")
                case .failed, .cancelled:
                    break
                default:
                    return
                }
                if once.first() { group.leave() }
            }
            connection.start(queue: .global())
            connections.append(connection)
        }
        _ = group.wait(timeout: .now() + seconds)
        for connection in connections { connection.cancel() }
        return found.all()
    }
}

private final class Found: @unchecked Sendable {
    private let lock = NSLock()
    private var names: [String] = []

    func add(_ name: String) {
        lock.lock()
        names.append(name)
        lock.unlock()
    }

    func all() -> [String] {
        lock.lock()
        defer { lock.unlock() }
        return names.sorted()
    }
}

private final class Once: @unchecked Sendable {
    private let lock = NSLock()
    private var used = false

    func first() -> Bool {
        lock.lock()
        defer { lock.unlock() }
        if used { return false }
        used = true
        return true
    }
}
