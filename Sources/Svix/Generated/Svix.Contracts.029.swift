import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Svix.API.Management.EnvironmentSettings {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomerOtel: CustomerOtel.Interface, Sendable {
        public protocol Interface {
            var test: Svix.API.Management.EnvironmentSettings.CustomerOtel.Test { get }
            func get() async throws(Svix.Failure) -> Svix.OtelConfigOut
            func replace(_ request: Svix.API.Management.EnvironmentSettings.CustomerOtel.Request.Replace) async throws(Svix.Failure)
            func delete() async throws(Svix.Failure)
        }
    }
}

extension Svix.API.Management.EnvironmentSettings.CustomerOtel: HTTP.Interface {}

extension Svix.API.Management.EnvironmentSettings.CustomerOtel.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/management/environment-settings/customer-otel"
    }
}

extension Svix.API.Management.EnvironmentSettings.CustomerOtel.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/management/environment-settings/customer-otel"
        HTTP.Body.json(Svix.API.Management.EnvironmentSettings.CustomerOtel.Request.Replace.self)
    }
}

extension Svix.API.Management.EnvironmentSettings.CustomerOtel.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/management/environment-settings/customer-otel"
    }
}

extension Svix.API.Management.EnvironmentSettings.CustomerOtel {
    public enum Request {}
}

extension Svix.API.Management.EnvironmentSettings.CustomerOtel.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("additionalHeaders")
        public var additionalHeaders: [String: String]?

        public init(url: String, additionalHeaders: [String: String]? = nil) {
            self.url = url
            self.additionalHeaders = additionalHeaders
        }
    }
}
