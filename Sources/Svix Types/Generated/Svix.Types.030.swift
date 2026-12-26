import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointSettings: Hashable, Sendable, JSON.Coded {
        @Named("responseTimeout")
        public var responseTimeout: Int64?
        @Named("disableEndpointOnFailureCount")
        public var disableEndpointOnFailureCount: UInt32?
        @Named("skipAutoDisableOnFailure")
        public var skipAutoDisableOnFailure: Bool?

        public init(responseTimeout: Int64? = nil, disableEndpointOnFailureCount: UInt32? = nil, skipAutoDisableOnFailure: Bool? = nil) {
            self.responseTimeout = responseTimeout
            self.disableEndpointOnFailureCount = disableEndpointOnFailureCount
            self.skipAutoDisableOnFailure = skipAutoDisableOnFailure
        }
    }
}
