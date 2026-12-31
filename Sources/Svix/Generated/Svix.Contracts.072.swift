public import Svix_Types

extension Svix.Path.Stats {
    public struct Endpoint: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Stats {
    public var endpoint: Svix.Path.Stats.Endpoint { .init(contract: contract) }
}
