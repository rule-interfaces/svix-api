public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Svix_Contracts_1

extension Svix.Path.AppStep {
    public struct DestinationStep: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let destinationId: String
    }
}

extension Svix.Path.AppStep {
    public func destination(_ destinationId: String) -> Svix.Path.AppStep.DestinationStep { .init(contract: contract, appId: appId, destinationId: destinationId) }
}

extension Svix.Path.AppStep.DestinationStep {
    public func get() async throws(Svix.Failure) -> Svix.DestinationOut { try await self.contract.app.destination.get(appId: self.appId, destinationId: self.destinationId) }

    public func replace(
        type: SvixContracts1.App.Destination.Request.Replace.TypeValue,
        uid: String? = nil,
        status: SvixContracts1.App.Destination.Request.Replace.Status? = nil,
        batchSize: Int64? = nil,
        maxWaitSecs: Int64? = nil,
        eventTypes: [String]? = nil,
        channels: [String]? = nil,
        metadata: [String: String]? = nil,
        config: SvixContracts1.App.Destination.Request.Replace.Config? = nil
    ) async throws(Svix.Failure) -> Svix.DestinationOut {
        try await self.contract.app.destination.replace(
            appId: self.appId,
            destinationId: self.destinationId,
            SvixContracts1.App.Destination.Request.Replace(
                type: type,
                uid: uid,
                status: status,
                batchSize: batchSize,
                maxWaitSecs: maxWaitSecs,
                eventTypes: eventTypes,
                channels: channels,
                metadata: metadata,
                config: config
            )
        ).body
    }

    public func update(
        type: SvixContracts1.App.Destination.Request.Update.TypeValue,
        uid: String? = nil,
        status: SvixContracts1.App.Destination.Request.Update.Status? = nil,
        batchSize: Int64? = nil,
        maxWaitSecs: Int64? = nil,
        eventTypes: [String]? = nil,
        channels: [String]? = nil,
        metadata: [String: String]? = nil,
        config: SvixContracts1.App.Destination.Request.Update.Config? = nil
    ) async throws(Svix.Failure) -> Svix.DestinationOut {
        try await self.contract.app.destination.update(
            appId: self.appId,
            destinationId: self.destinationId,
            SvixContracts1.App.Destination.Request.Update(
                type: type,
                uid: uid,
                status: status,
                batchSize: batchSize,
                maxWaitSecs: maxWaitSecs,
                eventTypes: eventTypes,
                channels: channels,
                metadata: metadata,
                config: config
            )
        )
    }

    public func delete() async throws(Svix.Failure) { try await self.contract.app.destination.delete(appId: self.appId, destinationId: self.destinationId) }

    public func sendExample(eventType: String, exampleIndex: UInt? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> JSON {
        try await self.contract.app.destination.sendExample(
            appId: self.appId,
            destinationId: self.destinationId,
            SvixContracts1.App.Destination.Request.SendExampleHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Destination.Request.SendExample(eventType: eventType, exampleIndex: exampleIndex)
        )
    }

    public func forceRetry(idempotencyKey: String? = nil) async throws(Svix.Failure) {
        try await self.contract.app.destination.forceRetry(
            appId: self.appId,
            destinationId: self.destinationId,
            SvixContracts1.App.Destination.Request.ForceRetryHeaders(idempotencyKey: idempotencyKey)
        )
    }

    public func skip(
        _ query: SvixContracts1.App.Destination.Request.SkipQuery,
        _ headers: SvixContracts1.App.Destination.Request.SkipHeaders,
        _ request: SvixContracts1.App.Destination.Request.Skip
    ) async throws(Svix.Failure) {
        try await self.contract.app.destination.skip(appId: self.appId, destinationId: self.destinationId, query, headers, request)
    }

    public func replaceReply(
        type: SvixContracts1.App.Destination.Request.Replace.TypeValue,
        uid: String? = nil,
        status: SvixContracts1.App.Destination.Request.Replace.Status? = nil,
        batchSize: Int64? = nil,
        maxWaitSecs: Int64? = nil,
        eventTypes: [String]? = nil,
        channels: [String]? = nil,
        metadata: [String: String]? = nil,
        config: SvixContracts1.App.Destination.Request.Replace.Config? = nil
    ) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.DestinationOut> {
        try await self.contract.app.destination.replace(
            appId: self.appId,
            destinationId: self.destinationId,
            SvixContracts1.App.Destination.Request.Replace(
                type: type,
                uid: uid,
                status: status,
                batchSize: batchSize,
                maxWaitSecs: maxWaitSecs,
                eventTypes: eventTypes,
                channels: channels,
                metadata: metadata,
                config: config
            )
        )
    }
}
