public import Svix_Types

extension Svix.Path {
    public struct OperationalWebhook: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path {
    public var operationalWebhook: Svix.Path.OperationalWebhook { .init(contract: contract) }
}
