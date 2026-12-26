import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.MsgStep {
    public struct Endpoint: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let msgId: String
    }
}

extension Svix.Path.AppStep.MsgStep {
    public var endpoint: Svix.Path.AppStep.MsgStep.Endpoint { .init(contract: contract, appId: appId, msgId: msgId) }
}

extension Svix.Path.AppStep.MsgStep.Endpoint {
    public func get(limit: UInt64? = nil, iterator: String? = nil) async throws(Svix.Failure) -> Svix.ListResponseMessageEndpointOut {
        try await self.contract.app.msg.endpoint.get(appId: self.appId, msgId: self.msgId, SvixContracts1.App.Msg.Endpoint.Request.GetQuery(limit: limit, iterator: iterator))
    }
}
