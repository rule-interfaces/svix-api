public import Svix_Types

extension Svix.Path.Auth {
    public struct AppPortalAccess: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth {
    public var appPortalAccess: Svix.Path.Auth.AppPortalAccess { .init(contract: contract) }
}
