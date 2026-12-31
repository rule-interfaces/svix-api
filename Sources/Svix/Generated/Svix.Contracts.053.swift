public import HTTP
public import HTTP_Router_Reply
public import Svix_Contracts_1

extension Svix.Path {
    public struct App: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path {
    public var app: Svix.Path.App { .init(contract: contract) }
}

extension Svix.Path.App {
    public func get(
        excludeAppsWithNoEndpoints: Bool? = nil,
        excludeAppsWithDisabledEndpoints: Bool? = nil,
        excludeAppsWithSvixPlayEndpoints: Bool? = nil,
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts1.App.Request.GetQuery.Order? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseApplicationOut {
        try await self.contract.app.get(
            SvixContracts1.App.Request.GetQuery(
                excludeAppsWithNoEndpoints: excludeAppsWithNoEndpoints,
                excludeAppsWithDisabledEndpoints: excludeAppsWithDisabledEndpoints,
                excludeAppsWithSvixPlayEndpoints: excludeAppsWithSvixPlayEndpoints,
                limit: limit,
                iterator: iterator,
                order: order
            )
        )
    }

    public func create(
        name: String,
        getIfExists: Bool? = nil,
        throttleRate: Int64? = nil,
        uid: String? = nil,
        metadata: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.ApplicationOut {
        try await self.contract.app.create(
            SvixContracts1.App.Request.CreateQuery(getIfExists: getIfExists),
            SvixContracts1.App.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Request.Create(name: name, throttleRate: throttleRate, uid: uid, metadata: metadata)
        ).body
    }

    public func createReply(
        name: String,
        getIfExists: Bool? = nil,
        throttleRate: Int64? = nil,
        uid: String? = nil,
        metadata: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.ApplicationOut> {
        try await self.contract.app.create(
            SvixContracts1.App.Request.CreateQuery(getIfExists: getIfExists),
            SvixContracts1.App.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Request.Create(name: name, throttleRate: throttleRate, uid: uid, metadata: metadata)
        )
    }
}
