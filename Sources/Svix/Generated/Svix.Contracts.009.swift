public import Svix_Types

extension Svix.Path.Auth.App.Item {
    public struct Poller: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.Auth.App.Item {
    public var poller: Svix.Path.Auth.App.Item.Poller { .init(contract: contract, appId: appId) }
}
