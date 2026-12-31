import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelnyxConfigOut: Hashable, Sendable, JSON.Coded {
        @Named("publicKey")
        public var publicKey: String

        public init(publicKey: String) {
            self.publicKey = publicKey
        }
    }
}
