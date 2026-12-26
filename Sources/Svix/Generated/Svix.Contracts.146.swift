public import Svix_Types

extension Svix.Path.AppStep.PollingEndpoint {
    public struct Item: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let sinkId: String
    }
}

extension Svix.Path.AppStep.PollingEndpoint {
    public func callAsFunction(_ sinkId: String) -> Svix.Path.AppStep.PollingEndpoint.Item { .init(contract: contract, appId: appId, sinkId: sinkId) }
}
