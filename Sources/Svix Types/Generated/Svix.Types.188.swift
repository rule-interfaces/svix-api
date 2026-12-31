public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocusignConfig: Hashable, Sendable, JSON.Coded {
        public var secret: String?

        public init(secret: String? = nil) {
            self.secret = secret
        }
    }
}
