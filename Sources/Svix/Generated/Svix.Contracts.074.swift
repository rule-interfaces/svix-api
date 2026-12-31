public import Svix_Types

extension Svix.Path.Stats {
    public struct App: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Stats {
    public var app: Svix.Path.Stats.App { .init(contract: contract) }
}
