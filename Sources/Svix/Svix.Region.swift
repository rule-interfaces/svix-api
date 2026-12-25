extension Svix {
    @frozen public enum Region: String, Hashable, Sendable, CaseIterable {
        case australia = "au"
        case canada = "ca"
        case europe = "eu"
        case india = "in"
        case unitedStates = "us"
    }
}
