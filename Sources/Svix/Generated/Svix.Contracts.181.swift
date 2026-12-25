extension Svix.Path {
    public struct Msg: Sendable {
        let contract: Svix.API
        public var broadcast: Svix.Path.Msg.Broadcast { .init(contract: contract) }

        public struct Broadcast: Sendable {
            let contract: Svix.API
            public func create(_ headers: Svix.API.Msg.Broadcast.Request.CreateHeaders, _ request: Svix.API.Msg.Broadcast.Request.Create) async throws(Svix.Failure) -> Svix.MessageBroadcastOut {
                try await self.contract.msg.broadcast.create(headers, request)
            }
        }
    }
}
