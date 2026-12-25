public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkExpungeContentsOut: Hashable, Sendable, JSON.Coded {
        public var results: [String: Svix.BulkExpungeContentsOut.Results]

        public init(results: [String: Svix.BulkExpungeContentsOut.Results]) {
            self.results = results
        }
    }
}

extension Svix.BulkExpungeContentsOut {
    public enum Results: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case expunged
        case notFound
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "expunged": .expunged
                case "not-found": .notFound
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .expunged: "expunged"
            case .notFound: "not-found"
            case .other(let value): value
            }
        }
    }
}
