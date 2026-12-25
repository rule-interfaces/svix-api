public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OperationalWebhook: OperationalWebhook.Interface, Sendable {
        public protocol Interface {
            var endpoint: Svix.API.OperationalWebhook.Endpoint { get }
        }
    }
}

extension Svix.API.OperationalWebhook: HTTP.Interface {}
