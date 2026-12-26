public import Svix_Types

extension Svix.Path.AppStep.EndpointStep.Connector {
    public struct Oauth: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep.Connector {
    public var oauth: Svix.Path.AppStep.EndpointStep.Connector.Oauth { .init(contract: contract, appId: appId, endpointId: endpointId) }
}
