public import Svix_Types

extension Svix.Path.Auth.Stream.Item {
    public struct Sink: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
    }
}

extension Svix.Path.Auth.Stream.Item {
    public var sink: Svix.Path.Auth.Stream.Item.Sink { .init(contract: contract, streamId: streamId) }
}
