import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.MsgStep {
    public struct Content: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let msgId: String
    }
}

extension Svix.Path.AppStep.MsgStep {
    public var content: Svix.Path.AppStep.MsgStep.Content { .init(contract: contract, appId: appId, msgId: msgId) }
}

extension Svix.Path.AppStep.MsgStep.Content {
    public func delete() async throws(Svix.Failure) { try await self.contract.app.msg.content.delete(appId: self.appId, msgId: self.msgId) }
}
