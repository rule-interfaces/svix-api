public import Svix_Types

extension Svix.Path.Management.Authentication {
    public struct Item: Sendable {
        package let contract: SvixContracts.API
        package let envId: String
    }
}

extension Svix.Path.Management.Authentication {
    public func callAsFunction(_ envId: String) -> Svix.Path.Management.Authentication.Item { .init(contract: contract, envId: envId) }
}
