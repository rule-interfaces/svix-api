public import Svix_Types

extension Svix.Path.Auth.App.Item {
    public struct Endpoint: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.Auth.App.Item {
    public func endpoint(_ endpointId: String) -> Svix.Path.Auth.App.Item.Endpoint { .init(contract: contract, appId: appId, endpointId: endpointId) }
}
