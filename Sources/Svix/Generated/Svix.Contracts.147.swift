public import Svix_Types

extension Svix.Path.AppStep.PollingEndpoint.Item {
    public struct Consumer: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let sinkId: String
    }
}

extension Svix.Path.AppStep.PollingEndpoint.Item {
    public var consumer: Svix.Path.AppStep.PollingEndpoint.Item.Consumer { .init(contract: contract, appId: appId, sinkId: sinkId) }
}
