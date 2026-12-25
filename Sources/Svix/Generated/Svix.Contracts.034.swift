import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Svix.API.App {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SettingsInternal: SettingsInternal.Interface, Sendable {
        public protocol Interface {
            func get(appId: String) async throws(Svix.Failure) -> Svix.ApplicationSettingsOut
            func update(appId: String, _ request: Svix.API.App.SettingsInternal.Request.Update) async throws(Svix.Failure) -> Svix.ApplicationSettingsOut
        }
    }
}

extension Svix.API.App.SettingsInternal: HTTP.Interface {}

extension Svix.API.App.SettingsInternal.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "settings-internal"
    }
}

extension Svix.API.App.SettingsInternal.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/app"
        \.appId
        "settings-internal"
        HTTP.Body.json(Svix.API.App.SettingsInternal.Request.Update.self)
    }
}

extension Svix.API.App.SettingsInternal {
    public enum Request {}
}

extension Svix.API.App.SettingsInternal.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("nonRetryableStatusCodes")
        public var nonRetryableStatusCodes: [Int64]?

        public init(nonRetryableStatusCodes: [Int64]? = nil) {
            self.nonRetryableStatusCodes = nonRetryableStatusCodes
        }
    }
}
