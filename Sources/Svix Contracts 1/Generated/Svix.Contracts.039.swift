public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Svix_Types

extension SvixContracts1.App.Stats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CountActive: CountActive.Interface, Sendable {
        public protocol Interface {
            func get(_ query: SvixContracts1.App.Stats.CountActive.Request.GetQuery) async throws(Svix.Failure) -> Svix.ActiveAppCount
        }
    }
}

extension SvixContracts1.App.Stats.CountActive: HTTP.Interface {}

extension SvixContracts1.App.Stats.CountActive.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app/stats/count-active"
        HTTP.Query.form(SvixContracts1.App.Stats.CountActive.Request.GetQuery.self)
    }
}

extension SvixContracts1.App.Stats.CountActive {
    public enum Request {}
}

extension SvixContracts1.App.Stats.CountActive.Request {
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
