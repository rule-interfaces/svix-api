public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep {
    public struct EndpointStep: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep {
    public func endpoint(_ endpointId: String) -> Svix.Path.AppStep.EndpointStep { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep {
    public func get() async throws(Svix.Failure) -> Svix.EndpointOut { try await self.contract.app.endpoint.get(appId: self.appId, endpointId: self.endpointId) }

    public func replace(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        description: String? = nil,
        throttleRate: Int64? = nil,
        uid: String? = nil,
        disabled: Bool? = nil,
        eventTypes: [String]? = nil,
        channels: [String]? = nil,
        channelsQuery: String? = nil,
        metadata: [String: String]? = nil
    ) async throws(Svix.Failure) -> Svix.EndpointOut {
        try await self.contract.app.endpoint.replace(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Endpoint.Request.Replace(
                url: url,
                description: description,
                throttleRate: throttleRate,
                uid: uid,
                disabled: disabled,
                eventTypes: eventTypes,
                channels: channels,
                channelsQuery: channelsQuery,
                metadata: metadata
            )
        ).body
    }

    public func update(
        description: String? = nil,
        throttleRate: Int64? = nil,
        uid: String? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        disabled: Bool? = nil,
        eventTypes: [String]? = nil,
        channels: [String]? = nil,
        channelsQuery: String? = nil,
        metadata: [String: String]? = nil
    ) async throws(Svix.Failure) -> Svix.EndpointOut {
        try await self.contract.app.endpoint.update(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Endpoint.Request.Update(
                description: description,
                throttleRate: throttleRate,
                uid: uid,
                url: url,
                disabled: disabled,
                eventTypes: eventTypes,
                channels: channels,
                channelsQuery: channelsQuery,
                metadata: metadata
            )
        )
    }

    public func delete() async throws(Svix.Failure) { try await self.contract.app.endpoint.delete(appId: self.appId, endpointId: self.endpointId) }

    public func cancelMsgs(createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, idempotencyKey: String? = nil) async throws(Svix.Failure) {
        try await self.contract.app.endpoint.cancelMsgs(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Endpoint.Request.CancelMsgsHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Endpoint.Request.CancelMsgs(createdBefore: createdBefore)
        )
    }

    public func replayMissing(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.ReplayOut {
        try await self.contract.app.endpoint.replayMissing(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Endpoint.Request.ReplayMissingHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Endpoint.Request.ReplayMissing(since: since, until: until)
        )
    }

    public func bulkReplay(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        eventTypes: [String]? = nil,
        channel: String? = nil,
        tag: String? = nil,
        status: Int64? = nil,
        statusCodeClass: Int64? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.ReplayOut {
        try await self.contract.app.endpoint.bulkReplay(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Endpoint.Request.BulkReplayHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Endpoint.Request.BulkReplay(since: since, until: until, eventTypes: eventTypes, channel: channel, tag: tag, status: status, statusCodeClass: statusCodeClass)
        )
    }

    public func recover(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.RecoverOut {
        try await self.contract.app.endpoint.recover(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Endpoint.Request.RecoverHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Endpoint.Request.Recover(since: since, until: until)
        )
    }

    public func sendExample(eventType: String, exampleIndex: UInt? = nil, payload: JSON? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.MessageOut {
        try await self.contract.app.endpoint.sendExample(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Endpoint.Request.SendExampleHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Endpoint.Request.SendExample(eventType: eventType, exampleIndex: exampleIndex, payload: payload)
        )
    }

    public func replaceReply(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        description: String? = nil,
        throttleRate: Int64? = nil,
        uid: String? = nil,
        disabled: Bool? = nil,
        eventTypes: [String]? = nil,
        channels: [String]? = nil,
        channelsQuery: String? = nil,
        metadata: [String: String]? = nil
    ) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.EndpointOut> {
        try await self.contract.app.endpoint.replace(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Endpoint.Request.Replace(
                url: url,
                description: description,
                throttleRate: throttleRate,
                uid: uid,
                disabled: disabled,
                eventTypes: eventTypes,
                channels: channels,
                channelsQuery: channelsQuery,
                metadata: metadata
            )
        )
    }
}
