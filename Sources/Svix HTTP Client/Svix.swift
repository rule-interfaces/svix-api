#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import Svix

    extension Svix {
        public static func origin(of region: Svix.Region?) -> IETF.RFC.`3986`.URI {
            guard let region else { return IETF.RFC.`3986`.URI(unchecked: "https://api.svix.com") }
            return IETF.RFC.`3986`.URI(unchecked: "https://api.\(region.rawValue).svix.com")
        }

        public static func client(token: Svix.Token, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return
                try client
                .origin(Svix.origin(of: token.region))
                .bearer(bearer)
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "Accept"), value: .init(unchecked: "application/json")))
        }
    }
#endif
