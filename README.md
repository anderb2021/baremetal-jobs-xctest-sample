# Baremetal Jobs XCTest sample

## XCTest starter for coding agents

Use main for the passing example. Compare the failing-tests branch and ask the agent to explain the assertion before proposing a fix.

**With Xcode** open BaremetalFixture.xcodeproj, choose BaremetalFixture and an iOS Simulator, then press ⌘U.

**Without Xcode** review the included [.mcp.json](.mcp.json) in Claude Code or [connect your client](https://github.com/anderb2021/baremetal-jobs-plugin/tree/main/integrations). Sign in through the browser. Approve only your chosen repository. Paste this first:

> Check whether my pushed GitHub revision can run BaremetalFixture on Baremetal Jobs. Show the commit and spending cap. Stop before submitting a job.

A five-minute run costs at most US$0.25 at US$0.05 per started minute. Forks use your balance. To try the [official sample](https://github.com/anderb2021/baremetal-jobs-xctest-sample) first, ask for the free sample only if available.

A minimal iOS app with XCTest tests. It exists so you can try [Baremetal Jobs](https://baremetal.ch/jobs): Claude builds an Xcode project on a hosted Mac, runs its tests on an iOS Simulator, and returns the results to the conversation. No Mac is needed on your side.

## Branches

Each branch shows one kind of result.

| Branch | What it shows | Result of a run |
| - | - | - |
| `main` | A passing run | 1 test, 1 passed |
| `failing-tests` | How failing tests are reported | 3 tests, 1 passed, 2 failed, each with its assertion |
| `staging/compiler-failure` | A project that does not compile | Failed, with the compiler's error line. No test runs |
| `spm-dependency` | A Swift package dependency ([swift-algorithms](https://github.com/apple/swift-algorithms), which pulls in swift-numerics) | 2 tests, 2 passed |

## Try it

The quick way needs no fork and no GitHub approval.

1. In Claude, add the Baremetal Jobs connector (`https://jobs.baremetal.ch/mcp`) and sign in. In Claude Code: `claude mcp add --transport http baremetal-jobs https://jobs.baremetal.ch/mcp`.
2. Ask Claude: "Run the Baremetal Jobs sample project."

That runs this repository's `main` project as it was on 12 December 2026 (commit `510e669`). It takes about two minutes, and your account's first run of it, at the default five-minute limit, is free. Later runs cost the normal price.

## Try the other branches

Apart from that sample run, Baremetal Jobs runs repositories you can push to, so start from your own copy.

1. Fork this repository. Untick "Copy the `main` branch only" if you want the other branches too.
2. In Claude, add the Baremetal Jobs connector (`https://jobs.baremetal.ch/mcp`) and sign in. In Claude Code: `claude mcp add --transport http baremetal-jobs https://jobs.baremetal.ch/mcp`.
3. Ask Claude: "Run the tests on the main branch of github.com/YOUR-NAME/baremetal-jobs-xctest-sample with Baremetal Jobs."
4. Approve access to the fork when Claude gives you the GitHub link. The first approval adds US$2.00 of starter credit, enough for this run and more.

## What comes back

From a run of `failing-tests` on 2 December 2026 (88.9 seconds, charged US$0.10):

```json
{
  "status": "failed",
  "tests": { "total_tests": 3, "passed_tests": 1, "failed_tests": 2, "skipped_tests": 0 },
  "failures": [
    { "test_name": "testSecondQueuePositionIsWrongOnPurpose()",
      "assertion": "XCTAssertEqual failed: (\"2\") is not equal to (\"3\") - Deliberate failure: the second queued job displays position 2, not 3." },
    { "test_name": "testThirdQueuePositionIsWrongOnPurpose()",
      "assertion": "XCTAssertTrue failed - Deliberate failure: the third queued job displays position 3." }
  ],
  "charge": { "charged_usd_cents": 10, "released_usd_cents": 15 }
}
```

A passing run of `main` takes about 93 seconds and costs the same US$0.10. The `spm-dependency` branch took 98 seconds, including the package downloads.

## Only check that it builds

Ask Claude "Does this project build?" and it runs a compile check: the scheme is built for the iOS Simulator and no test is run, so a project needs no test target. On 15 December 2026 a compile check of `main` came back in 63 seconds (the build itself took 8) and cost US$0.05. A compile check of the commit that does not compile came back in 38 seconds with the compiler's error, and cost nothing.

## What is in the project

- `App/BaremetalFixture.swift`: a one-screen SwiftUI app and the function under test.
- `Tests/HostedTests.swift`: the XCTest cases.
- `BaremetalFixture.xcodeproj`: the Xcode project, with the shared scheme `BaremetalFixture`.

It meets what a run needs: an `.xcodeproj`, a shared scheme, tests that run on the iOS Simulator, and no signing identity or secrets. A compile check needs the same, without the tests.

## Links

- Documentation, price and limits: https://baremetal.ch/jobs
- Claude Code plugin: https://github.com/anderb2021/baremetal-jobs-plugin

## License

MIT. See [LICENSE](LICENSE).
