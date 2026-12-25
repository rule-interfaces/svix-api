public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.Ingest.Source.Endpoint {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secret: Secret.Interface, Sendable {
        public protocol Interface {
            var rotate: Svix.API.Ingest.Source.Endpoint.Secret.Rotate { get }
            func get(sourceId: String, endpointId: String) async throws(Svix.Failure) -> Svix.IngestEndpointSecretOut
        }
    }
}

extension Svix.API.Ingest.Source.Endpoint.Secret: HTTP.Interface {}

extension Svix.API.Ingest.Source.Endpoint.Secret.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ingest/api/v1/source"
        \.sourceId
        "endpoint"
        \.endpointId
        "secret"
    }
}
