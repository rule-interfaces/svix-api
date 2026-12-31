import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.MsgStep {
    public struct Raw: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let msgId: String
    }
}

extension Svix.Path.AppStep.MsgStep {
    public var raw: Svix.Path.AppStep.MsgStep.Raw { .init(contract: contract, appId: appId, msgId: msgId) }
}

extension Svix.Path.AppStep.MsgStep.Raw {
    public func get() async throws(Svix.Failure) -> Svix.MessageRawPayloadOut { try await self.contract.app.msg.raw.get(appId: self.appId, msgId: self.msgId) }
}
