import Foundation

/// A path clicked in terminal output often ends with the punctuation of the
/// sentence around it ("see /tmp/notes.md."). Link detection keeps that
/// punctuation, so the path doesn't exist and the link would be blocked.
enum LinkPathTrim {
    /// Characters that end a sentence or close a bracket/quote around a path.
    static let trailingPunctuation: Set<Character> = [".", ",", ";", ":", "!", "?", ")", "]", "}", ">", "'", "\"", "`"]

    /// `path` if it exists; otherwise the longest prefix, made by dropping
    /// trailing punctuation one character at a time, that exists. If none
    /// does, `path` unchanged, so the caller reports the original target.
    static func existingPath(_ path: String, exists: (String) -> Bool) -> String {
        if exists(path) { return path }
        var candidate = Substring(path)
        while let last = candidate.last, trailingPunctuation.contains(last) {
            candidate = candidate.dropLast()
            if !candidate.isEmpty, exists(String(candidate)) { return String(candidate) }
        }
        return path
    }
}
