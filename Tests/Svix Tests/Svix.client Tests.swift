#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Interface
    import JSON
    import Svix
    import Svix_HTTP_Client
    import Synchronization
    import Standard_Library_Extensions_Test_Support
    import Testing

    extension Svix.Token {
        @Suite
        struct Test {
            @Suite
            struct Unit {}

            @Suite
            struct Integration {}
        }
    }

    extension Svix.Token.Test.Unit {
        @Test(
            arguments: [
                (token: "testsk_abc.eu", origin: "https://api.eu.svix.com"),
                (token: "sk_abc.us", origin: "https://api.us.svix.com"),
                (token: "sk_abc", origin: "https://api.svix.com"),
            ]
        )
        func `the region a token ends with chooses the origin`(token: String, origin: String) {
            #expect(Svix.origin(of: Svix.Token(token).region).description == origin)
        }
    }

    extension Svix.Token.Test.Integration {
        @Test(.hang)
        func `the client sends a whole request to the token's region`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                let reply = #"{"eventType":"user.signup","payload":{},"id":"msg_1","timestamp":"2026-12-25T00:00:00Z"}"#
                return HTTP.Router.Response(status: .accepted, headers: [], content: reply.utf8.map(Byte.init(bitPattern:)))
            }
            let svix = Svix.API(over: try Svix.client(token: "testsk_abc.eu", over: network))

            _ = try await svix.app.msg.create(
                appId: "app_1",
                .init(withContent: false),
                .init(idempotencyKey: "key-1"),
                .init(eventType: "user.signup", payload: ["email": "test@example.com"])
            )

            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.eu.svix.com/api/v1/app/app_1/msg?with_content=false")
            #expect(request.headers[.authorization].first?.text == "Bearer testsk_abc.eu")
            #expect(request.headers[.init(unchecked: "Accept")].first?.text == "application/json")
            #expect(request.headers[.init(unchecked: "idempotency-key")].first?.text == "key-1")
            #expect(request.headers[.contentType].first?.text == "application/json")
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"eventType":"user.signup","payload":{"email":"test@example.com"}}"#)
        }
    }
#endif
