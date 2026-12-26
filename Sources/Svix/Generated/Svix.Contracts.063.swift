public import Svix_Types

extension Svix.Path {
    public struct Environment: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path {
    public var environment: Svix.Path.Environment { .init(contract: contract) }
}
