public import Svix_Types

extension Svix.Path.Stats {
    public struct Usage: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Stats {
    public var usage: Svix.Path.Stats.Usage { .init(contract: contract) }
}
