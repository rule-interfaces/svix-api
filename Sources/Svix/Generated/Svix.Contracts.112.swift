public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Environment: Environment.Interface, Sendable {
        public protocol Interface {
            var settings: Svix.API.Environment.Settings { get }
            var export: Svix.API.Environment.Export { get }
            var `import`: Svix.API.Environment.Import { get }
        }
    }
}

extension Svix.API.Environment: HTTP.Interface {}
