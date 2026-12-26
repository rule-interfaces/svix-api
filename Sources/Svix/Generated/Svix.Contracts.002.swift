public import Svix_Types

extension Svix {
    public struct Path: Sendable {
        package let contract: SvixContracts.API

        public init(_ api: SvixContracts.API) { contract = api }
    }
}

extension Svix.Path {
    public struct Auth: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path {
    public var auth: Svix.Path.Auth { .init(contract: contract) }
}
