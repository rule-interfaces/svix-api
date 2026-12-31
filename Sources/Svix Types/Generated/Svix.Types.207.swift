public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TricentisQtestConfig: Hashable, Sendable, JSON.Coded {
        public var secret: String

        public init(secret: String) {
            self.secret = secret
        }
    }
}
