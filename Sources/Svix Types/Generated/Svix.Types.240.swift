public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureServiceBusConfigOut: Hashable, Sendable, JSON.Coded {
        @Named("queueOrTopic")
        public var queueOrTopic: String
        public var auth: Svix.AzureServiceBusConfigOut.Auth
        public var namespace: String?
        @Named("endpointUrl")
        public var endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(queueOrTopic: String, auth: Svix.AzureServiceBusConfigOut.Auth, namespace: String? = nil, endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.queueOrTopic = queueOrTopic
            self.auth = auth
            self.namespace = namespace
            self.endpointUrl = endpointUrl
        }
    }
}

extension Svix.AzureServiceBusConfigOut.Auth.TypeValue {
    public var description: String { rawValue }
}

extension Svix.AzureServiceBusConfigOut.Auth {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sas
    }
}

extension Svix.AzureServiceBusConfigOut {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Auth: Hashable, Sendable, JSON.Coded {
        public let type: Svix.AzureServiceBusConfigOut.Auth.TypeValue
        public var config: Svix.AzureServiceBusSasAuthOut

        public init(config: Svix.AzureServiceBusSasAuthOut) {
            self.config = config
            self.type = .sas
        }

        private init(type: Svix.AzureServiceBusConfigOut.Auth.TypeValue, config: Svix.AzureServiceBusSasAuthOut) {
            self.type = type
            self.config = config
        }
    }
}
