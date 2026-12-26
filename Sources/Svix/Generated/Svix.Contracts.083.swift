public import Svix_Types

extension Svix.Path.Stream {
    public struct Transformations: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Stream {
    public var transformations: Svix.Path.Stream.Transformations { .init(contract: contract) }
}
