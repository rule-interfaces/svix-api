public import Svix_Types

extension Svix.Path.Auth {
    public struct Dashboard: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth {
    public var dashboard: Svix.Path.Auth.Dashboard { .init(contract: contract) }
}
