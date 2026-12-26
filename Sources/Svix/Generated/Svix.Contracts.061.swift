public import Svix_Types

extension Svix.Path.EventType {
    public struct Export: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.EventType {
    public var export: Svix.Path.EventType.Export { .init(contract: contract) }
}
