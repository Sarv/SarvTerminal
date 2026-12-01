import Testing
@testable import Ghostty

struct LinkPathTrimTests {
    private func exists(_ paths: Set<String>) -> (String) -> Bool { { paths.contains($0) } }

    @Test func keepsAnExistingPath() {
        #expect(LinkPathTrim.existingPath("/a/b.md", exists: exists(["/a/b.md"])) == "/a/b.md")
    }

    @Test func dropsSentencePeriod() {
        #expect(LinkPathTrim.existingPath("/a/b.md.", exists: exists(["/a/b.md"])) == "/a/b.md")
    }

    @Test func dropsSeveralClosingCharacters() {
        #expect(LinkPathTrim.existingPath("/a/b.md).", exists: exists(["/a/b.md"])) == "/a/b.md")
        #expect(LinkPathTrim.existingPath("/a/b.md\",", exists: exists(["/a/b.md"])) == "/a/b.md")
    }

    @Test func keepsAFileWhoseNameEndsInPunctuation() {
        #expect(LinkPathTrim.existingPath("/a/b.", exists: exists(["/a/b.", "/a/b"])) == "/a/b.")
    }

    @Test func returnsOriginalWhenNothingExists() {
        #expect(LinkPathTrim.existingPath("/a/missing.md.", exists: exists([])) == "/a/missing.md.")
    }

    @Test func neverTrimsToEmpty() {
        #expect(LinkPathTrim.existingPath("...", exists: exists([""])) == "...")
    }

    @Test func leavesOtherTrailingCharactersAlone() {
        #expect(LinkPathTrim.existingPath("/a/bx", exists: exists(["/a/b"])) == "/a/bx")
    }
}
