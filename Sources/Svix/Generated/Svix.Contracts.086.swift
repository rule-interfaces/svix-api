public import Svix_Types

extension Svix.Path.Stream.Transformations {
    public struct V2: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Stream.Transformations {
    public var v2: Svix.Path.Stream.Transformations.V2 { .init(contract: contract) }
}
