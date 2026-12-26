import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TailscaleConfig: Hashable, Sendable, JSON.Coded {
        public var secret: String
        @Named("timestampGraceSeconds")
        public var timestampGraceSeconds: UInt32?

        public init(secret: String, timestampGraceSeconds: UInt32? = nil) {
            self.secret = secret
            self.timestampGraceSeconds = timestampGraceSeconds
        }
    }
}
