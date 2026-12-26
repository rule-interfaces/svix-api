public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Msg {
    public struct Broadcast: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Msg {
    public var broadcast: Svix.Path.Msg.Broadcast { .init(contract: contract) }
}

extension Svix.Path.Msg.Broadcast {
    public func create(_ headers: SvixContracts2.Msg.Broadcast.Request.CreateHeaders, _ request: SvixContracts2.Msg.Broadcast.Request.Create) async throws(Svix.Failure) -> Svix.MessageBroadcastOut {
        try await self.contract.msg.broadcast.create(headers, request)
    }
}
