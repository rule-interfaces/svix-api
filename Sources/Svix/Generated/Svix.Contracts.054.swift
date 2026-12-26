public import Svix_Types

extension Svix.Path.App {
    public struct Stats: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.App {
    public var stats: Svix.Path.App.Stats { .init(contract: contract) }
}
