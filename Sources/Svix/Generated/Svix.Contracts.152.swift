public import Svix_Types

extension Svix.Path.AppStep {
    public struct Inbound: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep {
    public var inbound: Svix.Path.AppStep.Inbound { .init(contract: contract, appId: appId) }
}
