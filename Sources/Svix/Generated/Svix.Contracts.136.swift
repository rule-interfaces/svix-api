public import Svix_Types

extension Svix.Path.AppStep.Attempt {
    public struct Endpoint: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep.Attempt {
    public var endpoint: Svix.Path.AppStep.Attempt.Endpoint { .init(contract: contract, appId: appId) }
}
