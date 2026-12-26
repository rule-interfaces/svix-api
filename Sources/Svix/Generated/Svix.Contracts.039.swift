public import Svix_Types

extension Svix.Path {
    public struct Management: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path {
    public var management: Svix.Path.Management { .init(contract: contract) }
}
