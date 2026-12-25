public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.Stats.Endpoint {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Svix.API.Stats.Endpoint.Count.Request.GetQuery) async throws(Svix.Failure) -> Svix.EndpointCountOut
        }
    }
}

extension Svix.API.Stats.Endpoint.Count: HTTP.Interface {}

extension Svix.API.Stats.Endpoint.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stats/endpoint/count"
        HTTP.Query.form(Svix.API.Stats.Endpoint.Count.Request.GetQuery.self)
    }
}

extension Svix.API.Stats.Endpoint.Count {
    public enum Request {}
}

extension Svix.API.Stats.Endpoint.Count.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var excludeSvixPlay: Bool?

        public init(excludeSvixPlay: Bool? = nil) {
            self.excludeSvixPlay = excludeSvixPlay
        }
    }
}
