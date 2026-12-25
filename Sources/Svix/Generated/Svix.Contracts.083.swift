public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Svix.API.App.Destination {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transformation: Transformation.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, destinationId: String) async throws(Svix.Failure) -> Svix.DestinationTransformationOut
            func update(appId: String, destinationId: String, _ request: Svix.API.App.Destination.Transformation.Request.Update) async throws(Svix.Failure) -> JSON
        }
    }
}

extension Svix.API.App.Destination.Transformation: HTTP.Interface {}

extension Svix.API.App.Destination.Transformation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "transformation"
    }
}

extension Svix.API.App.Destination.Transformation.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "transformation"
        HTTP.Body.json(Svix.API.App.Destination.Transformation.Request.Update.self)
    }
}

extension Svix.API.App.Destination.Transformation {
    public enum Request {}
}

extension Svix.API.App.Destination.Transformation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: String?

        public init(code: String? = nil) {
            self.code = code
        }
    }
}
