public import Svix_Types

extension Svix.Path {
    public struct Stats: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path {
    public var stats: Svix.Path.Stats { .init(contract: contract) }
}
