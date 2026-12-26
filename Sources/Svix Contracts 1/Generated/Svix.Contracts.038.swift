import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SettingsInternal: SettingsInternal.Interface, Sendable {
        public protocol Interface {
            func get(appId: String) async throws(Svix.Failure) -> Svix.ApplicationSettingsOut
            func update(appId: String, _ request: SvixContracts1.App.SettingsInternal.Request.Update) async throws(Svix.Failure) -> Svix.ApplicationSettingsOut
        }
    }
}

extension SvixContracts1.App.SettingsInternal: HTTP.Interface {}

extension SvixContracts1.App.SettingsInternal.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "settings-internal"
    }
}

extension SvixContracts1.App.SettingsInternal.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/app"
        \.appId
        "settings-internal"
        HTTP.Body.json(SvixContracts1.App.SettingsInternal.Request.Update.self)
    }
}

extension SvixContracts1.App.SettingsInternal {
    public enum Request {}
}

extension SvixContracts1.App.SettingsInternal.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("nonRetryableStatusCodes")
        public var nonRetryableStatusCodes: [Int64]?

        public init(nonRetryableStatusCodes: [Int64]? = nil) {
            self.nonRetryableStatusCodes = nonRetryableStatusCodes
        }
    }
}
