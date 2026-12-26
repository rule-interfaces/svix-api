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

extension SvixContracts1.Auth.Dashboard.McpOauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Grant: Grant.Interface, Sendable {
        public protocol Interface {
            func get(_ query: SvixContracts1.Auth.Dashboard.McpOauth.Grant.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseMcpOAuthGrantOut
            func delete(grantId: String) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts1.Auth.Dashboard.McpOauth.Grant: HTTP.Interface {}

extension SvixContracts1.Auth.Dashboard.McpOauth.Grant.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/auth/dashboard/mcp-oauth/grant"
        HTTP.Query.form(SvixContracts1.Auth.Dashboard.McpOauth.Grant.Request.GetQuery.self)
    }
}

extension SvixContracts1.Auth.Dashboard.McpOauth.Grant.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/auth/dashboard/mcp-oauth/grant"
        \.grantId
    }
}

extension SvixContracts1.Auth.Dashboard.McpOauth.Grant {
    public enum Request {}
}

extension SvixContracts1.Auth.Dashboard.McpOauth.Grant.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts1.Auth.Dashboard.McpOauth.Grant.Request.GetQuery.Order?

        public init(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts1.Auth.Dashboard.McpOauth.Grant.Request.GetQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension SvixContracts1.Auth.Dashboard.McpOauth.Grant.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts1.Auth.Dashboard.McpOauth.Grant.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}
