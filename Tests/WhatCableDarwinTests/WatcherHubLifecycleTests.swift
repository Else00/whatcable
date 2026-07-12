import Testing
@testable import WhatCableDarwinBackend

@MainActor
@Suite("WatcherHub lifecycle")
struct WatcherHubLifecycleTests {
    @Test("fresh instances are stopped and stop is idempotent")
    func freshInstanceStopIsIdempotent() {
        let hub = WatcherHub()

        #expect(!hub.isRunning)
        hub.stop()
        hub.stop()
        hub.refreshAll()
        #expect(!hub.isRunning)
    }
}
