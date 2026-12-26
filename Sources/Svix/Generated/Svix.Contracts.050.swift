public import Svix_Types

extension Svix.Path.Management {
    public struct Organization: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Management {
    public var organization: Svix.Path.Management.Organization { .init(contract: contract) }
}
