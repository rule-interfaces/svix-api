import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.MsgStep.AttemptStep {
    public struct Headers: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let msgId: String
        package let attemptId: String
    }
}

extension Svix.Path.AppStep.MsgStep.AttemptStep {
    public var headers: Svix.Path.AppStep.MsgStep.AttemptStep.Headers { .init(contract: contract, appId: appId, msgId: msgId, attemptId: attemptId) }
}

extension Svix.Path.AppStep.MsgStep.AttemptStep.Headers {
    public func get() async throws(Svix.Failure) -> Svix.MessageAttemptHeadersOut {
        try await self.contract.app.msg.attempt.headers.get(appId: self.appId, msgId: self.msgId, attemptId: self.attemptId)
    }
}
