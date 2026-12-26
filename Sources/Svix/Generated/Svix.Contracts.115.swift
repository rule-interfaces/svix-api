public import HTTP
public import HTTP_Router_Reply
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path {
    public struct AppStep: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path {
    public func app(_ appId: String) -> Svix.Path.AppStep { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep {
    public func get() async throws(Svix.Failure) -> Svix.ApplicationOut { try await self.contract.app.get(appId: self.appId) }

    public func replace(name: String, throttleRate: Int64? = nil, uid: String? = nil, metadata: [String: String]? = nil) async throws(Svix.Failure) -> Svix.ApplicationOut {
        try await self.contract.app.replace(appId: self.appId, SvixContracts1.App.Request.Replace(name: name, throttleRate: throttleRate, uid: uid, metadata: metadata)).body
    }

    public func update(name: String? = nil, throttleRate: Int64? = nil, uid: String? = nil, metadata: [String: String]? = nil) async throws(Svix.Failure) -> Svix.ApplicationOut {
        try await self.contract.app.update(appId: self.appId, SvixContracts1.App.Request.Update(name: name, throttleRate: throttleRate, uid: uid, metadata: metadata))
    }

    public func delete() async throws(Svix.Failure) { try await self.contract.app.delete(appId: self.appId) }

    public func autoConfig(idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.AutoConfigV1Out {
        try await self.contract.app.autoConfig(appId: self.appId, SvixContracts1.App.Request.AutoConfigHeaders(idempotencyKey: idempotencyKey))
    }

    public func replaceReply(
        name: String,
        throttleRate: Int64? = nil,
        uid: String? = nil,
        metadata: [String: String]? = nil
    ) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.ApplicationOut> {
        try await self.contract.app.replace(appId: self.appId, SvixContracts1.App.Request.Replace(name: name, throttleRate: throttleRate, uid: uid, metadata: metadata))
    }
}
