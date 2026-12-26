import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.MsgStep.AttemptStep {
    public struct Content: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let msgId: String
        package let attemptId: String
    }
}

extension Svix.Path.AppStep.MsgStep.AttemptStep {
    public var content: Svix.Path.AppStep.MsgStep.AttemptStep.Content { .init(contract: contract, appId: appId, msgId: msgId, attemptId: attemptId) }
}

extension Svix.Path.AppStep.MsgStep.AttemptStep.Content {
    public func delete() async throws(Svix.Failure) { try await self.contract.app.msg.attempt.content.delete(appId: self.appId, msgId: self.msgId, attemptId: self.attemptId) }
}
