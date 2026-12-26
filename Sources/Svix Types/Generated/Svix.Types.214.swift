public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FontSizeConfig: Hashable, Sendable, JSON.Coded {
        public var base: Int64?

        public init(base: Int64? = nil) {
            self.base = base
        }
    }
}
