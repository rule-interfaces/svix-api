public import Svix_Types

extension Svix.Path.EventType {
    public struct List: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.EventType {
    public var list: Svix.Path.EventType.List { .init(contract: contract) }
}
