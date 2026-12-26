public import Svix_Types

extension Svix.Path.Auth {
    public struct Stream: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth {
    public var stream: Svix.Path.Auth.Stream { .init(contract: contract) }
}
