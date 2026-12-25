extension Svix.Path {
    public struct Stats: Sendable {
        let contract: Svix.API
        public var usage: Svix.Path.Stats.Usage { .init(contract: contract) }
        public var endpoint: Svix.Path.Stats.Endpoint { .init(contract: contract) }
        public var app: Svix.Path.Stats.App { .init(contract: contract) }
        public func app(_ appId: String) -> Svix.Path.Stats.AppStep { .init(contract: contract, appId: appId) }

        public struct Usage: Sendable {
            let contract: Svix.API
            public var eventTypes: Svix.Path.Stats.Usage.EventTypes { .init(contract: contract) }
            public var app: Svix.Path.Stats.Usage.App { .init(contract: contract) }

            public struct EventTypes: Sendable {
                let contract: Svix.API
                public func replace() async throws(Svix.Failure) -> Svix.AggregateEventTypesOut { try await self.contract.stats.usage.eventTypes.replace() }
            }

            public struct App: Sendable {
                let contract: Svix.API
                public func create(_ headers: Svix.API.Stats.Usage.App.Request.CreateHeaders, _ request: Svix.API.Stats.Usage.App.Request.Create) async throws(Svix.Failure) -> Svix.AppUsageStatsOut {
                    try await self.contract.stats.usage.app.create(headers, request)
                }
            }
        }

        public struct Endpoint: Sendable {
            let contract: Svix.API
            public var count: Svix.Path.Stats.Endpoint.Count { .init(contract: contract) }

            public struct Count: Sendable {
                let contract: Svix.API
                public func get(excludeSvixPlay: Bool? = nil) async throws(Svix.Failure) -> Svix.EndpointCountOut {
                    try await self.contract.stats.endpoint.count.get(Svix.API.Stats.Endpoint.Count.Request.GetQuery(excludeSvixPlay: excludeSvixPlay))
                }
            }
        }

        public struct App: Sendable {
            let contract: Svix.API
        }

        public struct AppStep: Sendable {
            let contract: Svix.API
            let appId: String
            public var ep: Svix.Path.Stats.AppStep.Ep { .init(contract: contract, appId: appId) }
            public var attempt: Svix.Path.Stats.AppStep.Attempt { .init(contract: contract, appId: appId) }
            public func endpoint(_ endpointId: String) -> Svix.Path.Stats.AppStep.Endpoint { .init(contract: contract, appId: appId, endpointId: endpointId) }

            public struct Ep: Sendable {
                let contract: Svix.API
                let appId: String
            }

            public struct Attempt: Sendable {
                let contract: Svix.API
                let appId: String
                public func get(
                    startDate: String? = nil,
                    endDate: String? = nil,
                    period: Svix.API.Stats.App.Attempt.Request.GetQuery.Period? = nil,
                    eventTypes: [String]? = nil
                ) async throws(Svix.Failure) -> Svix.AttemptStatisticsResponse {
                    try await self.contract.stats.app.attempt.get(
                        appId: self.appId,
                        Svix.API.Stats.App.Attempt.Request.GetQuery(startDate: startDate, endDate: endDate, period: period, eventTypes: eventTypes)
                    )
                }
            }

            public struct Endpoint: Sendable {
                let contract: Svix.API
                let appId: String
                let endpointId: String
                public var attempt: Svix.Path.Stats.AppStep.Endpoint.Attempt { .init(contract: contract, appId: appId, endpointId: endpointId) }

                public struct Attempt: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let endpointId: String
                    public func get(startDate: String? = nil, endDate: String? = nil) async throws(Svix.Failure) -> Svix.EndpointAttemptStatisticsResponse {
                        try await self.contract.stats.app.ep.attempt.get(
                            appId: self.appId,
                            endpointId: self.endpointId,
                            Svix.API.Stats.App.Ep.Attempt.Request.GetQuery(startDate: startDate, endDate: endDate)
                        )
                    }
                }
            }
        }
    }
}
