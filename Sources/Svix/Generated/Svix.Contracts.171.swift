import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep {
    public struct MsgStep: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let msgId: String
    }
}

extension Svix.Path.AppStep {
    public func msg(_ msgId: String) -> Svix.Path.AppStep.MsgStep { .init(contract: contract, appId: appId, msgId: msgId) }
}

extension Svix.Path.AppStep.MsgStep {
    public func get(withContent: Bool? = nil) async throws(Svix.Failure) -> Svix.MessageOut {
        try await self.contract.app.msg.get(appId: self.appId, msgId: self.msgId, SvixContracts1.App.Msg.Request.GetAppIdMsgIdQuery(withContent: withContent))
    }
}
