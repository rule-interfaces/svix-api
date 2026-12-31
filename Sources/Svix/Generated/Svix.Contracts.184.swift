public import Svix_Types

extension Svix.Path.AppStep.Integ {
    public struct Key: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let integId: String
    }
}

extension Svix.Path.AppStep.Integ {
    public var key: Svix.Path.AppStep.Integ.Key { .init(contract: contract, appId: appId, integId: integId) }
}
