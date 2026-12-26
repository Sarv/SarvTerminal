import Testing
@testable import Ghostty

struct TransferStateTests {
    @Test func failedCopyWithWholeFileCountsAsDone() {
        #expect(TransferState.landedComplete(destSize: 300, total: 300, sawPartial: true))
    }

    @Test func partialFileIsAFailure() {
        #expect(!TransferState.landedComplete(destSize: 210, total: 300, sawPartial: true))
    }

    @Test func unreadableSizeIsAFailure() {
        #expect(!TransferState.landedComplete(destSize: nil, total: 300, sawPartial: true))
    }

    @Test func olderSameSizeFileIsNotTakenAsSuccess() {
        #expect(!TransferState.landedComplete(destSize: 300, total: 300, sawPartial: false))
    }

    @Test func directoriesNeverQualify() {
        #expect(!TransferState.landedComplete(destSize: 0, total: 0, sawPartial: true))
    }
}
