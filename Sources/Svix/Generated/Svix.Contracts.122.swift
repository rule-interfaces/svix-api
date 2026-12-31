public import Svix_Types

extension Svix.Path.AppStep {
    public struct McpEvents: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep {
    public var mcpEvents: Svix.Path.AppStep.McpEvents { .init(contract: contract, appId: appId) }
}
