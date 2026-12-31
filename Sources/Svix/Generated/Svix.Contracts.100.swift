public import Svix_Types

extension Svix.Path {
    public struct Msg: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path {
    public var msg: Svix.Path.Msg { .init(contract: contract) }
}
