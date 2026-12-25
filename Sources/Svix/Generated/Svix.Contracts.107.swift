public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.EventType {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            var openapi: Svix.API.EventType.Export.Openapi { get }
        }
    }
}

extension Svix.API.EventType.Export: HTTP.Interface {}
