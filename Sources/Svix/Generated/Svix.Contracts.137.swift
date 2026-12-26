public import Coder
public import IETF_RFC_3339
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.Attempt {
    public struct MsgStep: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let msgId: String
    }
}

extension Svix.Path.AppStep.Attempt {
    public func msg(_ msgId: String) -> Svix.Path.AppStep.Attempt.MsgStep { .init(contract: contract, appId: appId, msgId: msgId) }
}

extension Svix.Path.AppStep.Attempt.MsgStep {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        status: Int64? = nil,
        statusCodeClass: Int64? = nil,
        channel: String? = nil,
        tag: String? = nil,
        endpointId: String? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        withContent: Bool? = nil,
        expandedStatuses: Bool? = nil,
        eventTypes: [String]? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseMessageAttemptOut {
        try await self.contract.app.attempt.msg.get(
            appId: self.appId,
            msgId: self.msgId,
            SvixContracts1.App.Attempt.Msg.Request.GetQuery(
                limit: limit,
                iterator: iterator,
                status: status,
                statusCodeClass: statusCodeClass,
                channel: channel,
                tag: tag,
                endpointId: endpointId,
                before: before,
                after: after,
                withContent: withContent,
                expandedStatuses: expandedStatuses,
                eventTypes: eventTypes
            )
        )
    }
}
