public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureServiceBusConfigIn: Hashable, Sendable, JSON.Coded {
        @Named("queueOrTopic")
        public var queueOrTopic: String
        public var auth: Svix.AzureServiceBusConfigIn.Auth
        public var namespace: String?
        @Named("endpointUrl")
        public var endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(queueOrTopic: String, auth: Svix.AzureServiceBusConfigIn.Auth, namespace: String? = nil, endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.queueOrTopic = queueOrTopic
            self.auth = auth
            self.namespace = namespace
            self.endpointUrl = endpointUrl
        }
    }
}

extension Svix.AzureServiceBusConfigIn.Auth.TypeValue {
    public var description: String { rawValue }
}

extension Svix.AzureServiceBusConfigIn.Auth {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sas
    }
}

extension Svix.AzureServiceBusConfigIn {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Auth: Hashable, Sendable, JSON.Coded {
        public let type: Svix.AzureServiceBusConfigIn.Auth.TypeValue
        public var config: Svix.AzureServiceBusSasAuthIn

        public init(config: Svix.AzureServiceBusSasAuthIn) {
            self.config = config
            self.type = .sas
        }

        private init(type: Svix.AzureServiceBusConfigIn.Auth.TypeValue, config: Svix.AzureServiceBusSasAuthIn) {
            self.type = type
            self.config = config
        }
    }
}
