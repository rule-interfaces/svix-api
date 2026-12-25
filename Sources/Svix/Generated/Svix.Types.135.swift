import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateTokenOut: Hashable, Sendable, JSON.Coded {
        @Named("ingestUrl")
        public var ingestUrl: String

        public init(ingestUrl: String) {
            self.ingestUrl = ingestUrl
        }
    }
}
