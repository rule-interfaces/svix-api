public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.App.Stats {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CountActive: CountActive.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Svix.API.App.Stats.CountActive.Request.GetQuery) async throws(Svix.Failure) -> Svix.ActiveAppCount
        }
    }
}

extension Svix.API.App.Stats.CountActive: HTTP.Interface {}

extension Svix.API.App.Stats.CountActive.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app/stats/count-active"
        HTTP.Query.form(Svix.API.App.Stats.CountActive.Request.GetQuery.self)
    }
}

extension Svix.API.App.Stats.CountActive {
    public enum Request {}
}

extension Svix.API.App.Stats.CountActive.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var excludeSvixPlay: Bool?
        public var excludeDisabled: Bool?

        public init(excludeSvixPlay: Bool? = nil, excludeDisabled: Bool? = nil) {
            self.excludeSvixPlay = excludeSvixPlay
            self.excludeDisabled = excludeDisabled
        }
    }
}
