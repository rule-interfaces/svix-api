public import Svix_Types

extension Svix.Path.Connector {
    public struct Oauth: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Connector {
    public var oauth: Svix.Path.Connector.Oauth { .init(contract: contract) }
}
