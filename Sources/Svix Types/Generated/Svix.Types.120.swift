public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureServiceBusConfigPatch: Hashable, Sendable, JSON.Coded {
        public var namespace: String?
        @Named("queueOrTopic")
        public var queueOrTopic: String?
        public var auth: Svix.AzureServiceBusConfigPatch.Auth?
        @Named("endpointUrl")
        public var endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(namespace: String? = nil, queueOrTopic: String? = nil, auth: Svix.AzureServiceBusConfigPatch.Auth? = nil, endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.namespace = namespace
            self.queueOrTopic = queueOrTopic
            self.auth = auth
            self.endpointUrl = endpointUrl
        }
    }
}

extension Svix.AzureServiceBusConfigPatch.Auth.TypeValue {
    public var description: String { rawValue }
}

extension Svix.AzureServiceBusConfigPatch.Auth {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sas
    }
}

extension Svix.AzureServiceBusConfigPatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Auth: Hashable, Sendable, JSON.Coded {
        public let type: Svix.AzureServiceBusConfigPatch.Auth.TypeValue
        public var config: Svix.AzureServiceBusSasAuthIn

        public init(config: Svix.AzureServiceBusSasAuthIn) {
            self.config = config
            self.type = .sas
        }

        private init(type: Svix.AzureServiceBusConfigPatch.Auth.TypeValue, config: Svix.AzureServiceBusSasAuthIn) {
            self.type = type
            self.config = config
        }
    }
}
