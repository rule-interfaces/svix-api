public import Svix_Types

extension Svix.Path.Auth {
    public struct App: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth {
    public var app: Svix.Path.Auth.App { .init(contract: contract) }
}
