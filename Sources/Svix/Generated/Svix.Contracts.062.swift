public import Svix_Types

extension Svix.Path.EventType {
    public struct Import: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.EventType {
    public var `import`: Svix.Path.EventType.Import { .init(contract: contract) }
}
