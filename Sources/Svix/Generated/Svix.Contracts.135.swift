public import Svix_Types

extension Svix.Path.AppStep {
    public struct Attempt: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep {
    public var attempt: Svix.Path.AppStep.Attempt { .init(contract: contract, appId: appId) }
}
