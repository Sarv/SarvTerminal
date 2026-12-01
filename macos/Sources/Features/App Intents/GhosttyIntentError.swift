enum GhosttyIntentError: Error, CustomLocalizedStringResourceConvertible {
    case appUnavailable
    case surfaceNotFound
    case permissionDenied

    var localizedStringResource: LocalizedStringResource {
        switch self {
        case .appUnavailable: "Sarv Terminal isn't ready yet. Try again in a moment."
        case .surfaceNotFound: "The terminal no longer exists."
        case .permissionDenied: "Sarv Terminal doesn't allow Shortcuts."
        }
    }
}
