import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Svix.API.App.Endpoint {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SettingsInternal: SettingsInternal.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, endpointId: String) async throws(Svix.Failure) -> Svix.EndpointSettings
            func update(appId: String, endpointId: String, _ request: Svix.API.App.Endpoint.SettingsInternal.Request.Update) async throws(Svix.Failure) -> Svix.EndpointSettings
        }
    }
}

extension Svix.API.App.Endpoint.SettingsInternal: HTTP.Interface {}

extension Svix.API.App.Endpoint.SettingsInternal.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "settings-internal"
    }
}

extension Svix.API.App.Endpoint.SettingsInternal.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "settings-internal"
        HTTP.Body.json(Svix.API.App.Endpoint.SettingsInternal.Request.Update.self)
    }
}

extension Svix.API.App.Endpoint.SettingsInternal {
    public enum Request {}
}

extension Svix.API.App.Endpoint.SettingsInternal.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("responseTimeout")
        public var responseTimeout: Int64?
        @Named("disableEndpointOnFailureCount")
        public var disableEndpointOnFailureCount: Int64?
        @Named("skipAutoDisableOnFailure")
        public var skipAutoDisableOnFailure: Bool?

        public init(responseTimeout: Int64? = nil, disableEndpointOnFailureCount: Int64? = nil, skipAutoDisableOnFailure: Bool? = nil) {
            self.responseTimeout = responseTimeout
            self.disableEndpointOnFailureCount = disableEndpointOnFailureCount
            self.skipAutoDisableOnFailure = skipAutoDisableOnFailure
        }
    }
}
