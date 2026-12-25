import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSettingsOut: Hashable, Sendable, JSON.Coded {
        @Named("nonRetryableStatusCodes")
        public var nonRetryableStatusCodes: [Int64]

        public init(nonRetryableStatusCodes: [Int64]) {
            self.nonRetryableStatusCodes = nonRetryableStatusCodes
        }
    }
}
