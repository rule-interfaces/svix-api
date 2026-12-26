public import Svix_Types

extension Svix.Path.Auth.Dashboard.McpOauth {
    public struct Client: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth.Dashboard.McpOauth {
    public var client: Svix.Path.Auth.Dashboard.McpOauth.Client { .init(contract: contract) }
}
