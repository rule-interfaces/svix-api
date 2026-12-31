public import Svix_Types

extension Svix.Path {
    public struct Ingest: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path {
    public var ingest: Svix.Path.Ingest { .init(contract: contract) }
}
