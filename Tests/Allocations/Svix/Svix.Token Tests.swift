#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Svix
    import Testing

    extension Allocations {
        @Test
        func `Region of a token`() {
            let token: Svix.Token = "testsk_secret.eu"
            Self.record("Svix.Token.region", expected: 2) { Benchmark.consume(token.region) }
        }
    }
#endif
