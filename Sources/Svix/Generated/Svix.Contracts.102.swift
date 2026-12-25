public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.EventType {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            var all: Svix.API.EventType.List.All { get }
        }
    }
}

extension Svix.API.EventType.List: HTTP.Interface {}
