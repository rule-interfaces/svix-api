public import Svix_Types

extension Svix.Path.Auth.Dashboard {
    public struct McpOauth: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth.Dashboard {
    public var mcpOauth: Svix.Path.Auth.Dashboard.McpOauth { .init(contract: contract) }
}
