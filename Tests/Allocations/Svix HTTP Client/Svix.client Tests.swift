#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Svix
    import Svix_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Client with the token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .init(202), headers: [], content: [])
            }
            let token: Svix.Token = "testsk_secret.eu"
            // A URI of a region is built from its parts and checked: its text and its two components.
            Self.record("Svix.origin(of:)", expected: 3) { Benchmark.consume(Svix.origin(of: .europe)) }
            // The client is a value of closures and texts: the origin and each header build theirs once.
            Self.record("Svix.client(token:over:)", expected: 18) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Svix.client(token: token, over: network))
                } catch {}
            }
        }
    }
#endif
