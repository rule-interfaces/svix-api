public import Svix_Types

extension Svix.Path.Stats.AppStep {
    public struct Endpoint: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.Stats.AppStep {
    public func endpoint(_ endpointId: String) -> Svix.Path.Stats.AppStep.Endpoint { .init(contract: contract, appId: appId, endpointId: endpointId) }
}
