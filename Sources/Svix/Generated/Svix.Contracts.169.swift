public import Coder
public import IETF_RFC_3339
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep {
    public struct Msg: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep {
    public var msg: Svix.Path.AppStep.EndpointStep.Msg { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.Msg {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        channel: String? = nil,
        tag: String? = nil,
        status: Int64? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        withContent: Bool? = nil,
        expandedStatuses: Bool? = nil,
        eventTypes: [String]? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseEndpointMessageOut {
        try await self.contract.app.endpoint.msg.get(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Endpoint.Msg.Request.GetQuery(
                limit: limit,
                iterator: iterator,
                channel: channel,
                tag: tag,
                status: status,
                before: before,
                after: after,
                withContent: withContent,
                expandedStatuses: expandedStatuses,
                eventTypes: eventTypes
            )
        )
    }
}
