public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts1.App.Destination {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transformation: Transformation.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, destinationId: String) async throws(Svix.Failure) -> Svix.DestinationTransformationOut
            func update(appId: String, destinationId: String, _ request: SvixContracts1.App.Destination.Transformation.Request.Update) async throws(Svix.Failure) -> JSON
        }
    }
}

extension SvixContracts1.App.Destination.Transformation: HTTP.Interface {}

extension SvixContracts1.App.Destination.Transformation.Get: HTTP.Operation {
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

extension SvixContracts1.App.Destination.Transformation.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "transformation"
        HTTP.Body.json(SvixContracts1.App.Destination.Transformation.Request.Update.self)
    }
}

extension SvixContracts1.App.Destination.Transformation {
    public enum Request {}
}

extension SvixContracts1.App.Destination.Transformation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: String?

        public init(code: String? = nil) {
            self.code = code
        }
    }
}
