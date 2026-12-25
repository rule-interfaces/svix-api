public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.Management.Organization {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Member: Member.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Svix.API.Management.Organization.Member.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseOrganizationMemberOut
        }
    }
}

extension Svix.API.Management.Organization.Member: HTTP.Interface {}

extension Svix.API.Management.Organization.Member.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/management/organization/member"
        HTTP.Query.form(Svix.API.Management.Organization.Member.Request.GetQuery.self)
    }
}

extension Svix.API.Management.Organization.Member {
    public enum Request {}
}

extension Svix.API.Management.Organization.Member.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.Management.Organization.Member.Request.GetQuery.Order?

        public init(limit: Int64? = nil, iterator: String? = nil, order: Svix.API.Management.Organization.Member.Request.GetQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension Svix.API.Management.Organization.Member.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}
