public import Svix_Types

extension Svix.Path.Management {
    public struct Authentication: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Management {
    public var authentication: Svix.Path.Management.Authentication { .init(contract: contract) }
}
