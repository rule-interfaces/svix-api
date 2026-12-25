public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMcpTokenOut: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var slug: String

        public init(token: String, slug: String) {
            self.token = token
            self.slug = slug
        }
    }
}
