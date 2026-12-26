public import Svix_Types

extension Svix.Path.Auth {
    public struct StreamPortalAccess: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth {
    public var streamPortalAccess: Svix.Path.Auth.StreamPortalAccess { .init(contract: contract) }
}
