import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.MsgStep {
    public struct AttemptStep: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let msgId: String
        package let attemptId: String
    }
}

extension Svix.Path.AppStep.MsgStep {
    public func attempt(_ attemptId: String) -> Svix.Path.AppStep.MsgStep.AttemptStep { .init(contract: contract, appId: appId, msgId: msgId, attemptId: attemptId) }
}

extension Svix.Path.AppStep.MsgStep.AttemptStep {
    public func get(expandedStatuses: Bool? = nil) async throws(Svix.Failure) -> Svix.MessageAttemptOut {
        try await self.contract.app.msg.attempt.get(
            appId: self.appId,
            msgId: self.msgId,
            attemptId: self.attemptId,
            SvixContracts1.App.Msg.Attempt.Request.GetQuery(expandedStatuses: expandedStatuses)
        )
    }
}
