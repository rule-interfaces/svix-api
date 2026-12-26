public import HTTP
public import HTTP_Router_Reply
public import Svix_Contracts_1
public import Svix_Types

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
        _ query: SvixContracts1.App.Request.CreateQuery,
        _ headers: SvixContracts1.App.Request.CreateHeaders,
        _ request: SvixContracts1.App.Request.Create
    ) async throws(Svix.Failure) -> Svix.ApplicationOut {
        try await self.contract.app.create(query, headers, request).body
    }

    public func createReply(
        _ query: SvixContracts1.App.Request.CreateQuery,
        _ headers: SvixContracts1.App.Request.CreateHeaders,
        _ request: SvixContracts1.App.Request.Create
    ) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.ApplicationOut> {
        try await self.contract.app.create(query, headers, request)
    }
}
