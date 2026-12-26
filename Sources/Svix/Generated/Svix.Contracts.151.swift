public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import Svix_Contracts_1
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

    public func cancelMsgs(_ headers: SvixContracts1.App.Endpoint.Request.CancelMsgsHeaders, _ request: SvixContracts1.App.Endpoint.Request.CancelMsgs) async throws(Svix.Failure) {
        try await self.contract.app.endpoint.cancelMsgs(appId: self.appId, endpointId: self.endpointId, headers, request)
    }

    public func replayMissing(
        _ headers: SvixContracts1.App.Endpoint.Request.ReplayMissingHeaders,
        _ request: SvixContracts1.App.Endpoint.Request.ReplayMissing
    ) async throws(Svix.Failure) -> Svix.ReplayOut {
        try await self.contract.app.endpoint.replayMissing(appId: self.appId, endpointId: self.endpointId, headers, request)
    }

    public func bulkReplay(_ headers: SvixContracts1.App.Endpoint.Request.BulkReplayHeaders, _ request: SvixContracts1.App.Endpoint.Request.BulkReplay) async throws(Svix.Failure) -> Svix.ReplayOut {
        try await self.contract.app.endpoint.bulkReplay(appId: self.appId, endpointId: self.endpointId, headers, request)
    }

    public func recover(_ headers: SvixContracts1.App.Endpoint.Request.RecoverHeaders, _ request: SvixContracts1.App.Endpoint.Request.Recover) async throws(Svix.Failure) -> Svix.RecoverOut {
        try await self.contract.app.endpoint.recover(appId: self.appId, endpointId: self.endpointId, headers, request)
    }

    public func sendExample(
        _ headers: SvixContracts1.App.Endpoint.Request.SendExampleHeaders,
        _ request: SvixContracts1.App.Endpoint.Request.SendExample
    ) async throws(Svix.Failure) -> Svix.MessageOut {
        try await self.contract.app.endpoint.sendExample(appId: self.appId, endpointId: self.endpointId, headers, request)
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
