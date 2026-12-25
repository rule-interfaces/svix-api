public import JSON

extension Svix.Path {
    public struct AppStep: Sendable {
        let contract: Svix.API
        let appId: String
        public var alertEmail: Svix.Path.AppStep.AlertEmail { .init(contract: contract, appId: appId) }
        public var settingsInternal: Svix.Path.AppStep.SettingsInternal { .init(contract: contract, appId: appId) }
        public var stats: Svix.Path.AppStep.Stats { .init(contract: contract, appId: appId) }
        public var endpoint: Svix.Path.AppStep.Endpoint { .init(contract: contract, appId: appId) }
        public var mcpEvents: Svix.Path.AppStep.McpEvents { .init(contract: contract, appId: appId) }
        public var msg: Svix.Path.AppStep.Msg { .init(contract: contract, appId: appId) }
        public var events: Svix.Path.AppStep.Events { .init(contract: contract, appId: appId) }
        public var attempt: Svix.Path.AppStep.Attempt { .init(contract: contract, appId: appId) }
        public var integration: Svix.Path.AppStep.Integration { .init(contract: contract, appId: appId) }
        public var autoconfig: Svix.Path.AppStep.Autoconfig { .init(contract: contract, appId: appId) }
        public var destination: Svix.Path.AppStep.Destination { .init(contract: contract, appId: appId) }
        public var poller: Svix.Path.AppStep.Poller { .init(contract: contract, appId: appId) }
        public var pollingEndpoint: Svix.Path.AppStep.PollingEndpoint { .init(contract: contract, appId: appId) }
        public var inbound: Svix.Path.AppStep.Inbound { .init(contract: contract, appId: appId) }
        public func endpoint(_ endpointId: String) -> Svix.Path.AppStep.EndpointStep { .init(contract: contract, appId: appId, endpointId: endpointId) }
        public func msg(_ msgId: String) -> Svix.Path.AppStep.MsgStep { .init(contract: contract, appId: appId, msgId: msgId) }
        public func integ(_ integId: String) -> Svix.Path.AppStep.Integ { .init(contract: contract, appId: appId, integId: integId) }
        public func autoconfig(_ autoconfigId: String) -> Svix.Path.AppStep.AutoconfigStep { .init(contract: contract, appId: appId, autoconfigId: autoconfigId) }
        public func destination(_ destinationId: String) -> Svix.Path.AppStep.DestinationStep { .init(contract: contract, appId: appId, destinationId: destinationId) }
        public func get() async throws(Svix.Failure) -> Svix.ApplicationOut { try await self.contract.app.get(appId: self.appId) }
        public func replace(name: String, throttleRate: Int64? = nil, uid: String? = nil, metadata: [String: String]? = nil) async throws(Svix.Failure) -> Svix.ApplicationOut {
            try await self.contract.app.replace(appId: self.appId, Svix.API.App.Request.Replace(name: name, throttleRate: throttleRate, uid: uid, metadata: metadata))
        }
        public func update(name: String? = nil, throttleRate: Int64? = nil, uid: String? = nil, metadata: [String: String]? = nil) async throws(Svix.Failure) -> Svix.ApplicationOut {
            try await self.contract.app.update(appId: self.appId, Svix.API.App.Request.Update(name: name, throttleRate: throttleRate, uid: uid, metadata: metadata))
        }
        public func delete() async throws(Svix.Failure) { try await self.contract.app.delete(appId: self.appId) }
        public func autoConfig(idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.AutoConfigV1Out {
            try await self.contract.app.autoConfig(appId: self.appId, Svix.API.App.Request.AutoConfigHeaders(idempotencyKey: idempotencyKey))
        }

        public struct AlertEmail: Sendable {
            let contract: Svix.API
            let appId: String
            public func update(email: String? = nil) async throws(Svix.Failure) {
                try await self.contract.app.alertEmail.update(appId: self.appId, Svix.API.App.AlertEmail.Request.Update(email: email))
            }
        }

        public struct SettingsInternal: Sendable {
            let contract: Svix.API
            let appId: String
            public func get() async throws(Svix.Failure) -> Svix.ApplicationSettingsOut { try await self.contract.app.settingsInternal.get(appId: self.appId) }
            public func update(nonRetryableStatusCodes: [Int64]? = nil) async throws(Svix.Failure) -> Svix.ApplicationSettingsOut {
                try await self.contract.app.settingsInternal.update(appId: self.appId, Svix.API.App.SettingsInternal.Request.Update(nonRetryableStatusCodes: nonRetryableStatusCodes))
            }
        }

        public struct Stats: Sendable {
            let contract: Svix.API
            let appId: String
            public var attempts: Svix.Path.AppStep.Stats.Attempts { .init(contract: contract, appId: appId) }

            public struct Attempts: Sendable {
                let contract: Svix.API
                let appId: String
                public func get(since: String, until: String, eventTypes: [String]? = nil) async throws(Svix.Failure) -> Svix.AppAttemptStatsOut {
                    try await self.contract.app.stats.attempts.get(appId: self.appId, Svix.API.App.Stats.Attempts.Request.GetQuery(since: since, until: until, eventTypes: eventTypes))
                }
            }
        }

        public struct Endpoint: Sendable {
            let contract: Svix.API
            let appId: String
            public func get(
                limit: Int64? = nil,
                iterator: String? = nil,
                order: Svix.API.App.Endpoint.Request.GetAppIdQueryQuery.Order? = nil
            ) async throws(Svix.Failure) -> Svix.ListResponseEndpointOut {
                try await self.contract.app.endpoint.get(appId: self.appId, Svix.API.App.Endpoint.Request.GetAppIdQueryQuery(limit: limit, iterator: iterator, order: order))
            }
            public func create(_ headers: Svix.API.App.Endpoint.Request.CreateHeaders, _ request: Svix.API.App.Endpoint.Request.Create) async throws(Svix.Failure) -> Svix.EndpointOut {
                try await self.contract.app.endpoint.create(appId: self.appId, headers, request)
            }
        }

        public struct McpEvents: Sendable {
            let contract: Svix.API
            let appId: String
            public var subscribe: Svix.Path.AppStep.McpEvents.Subscribe { .init(contract: contract, appId: appId) }
            public var unsubscribe: Svix.Path.AppStep.McpEvents.Unsubscribe { .init(contract: contract, appId: appId) }

            public struct Subscribe: Sendable {
                let contract: Svix.API
                let appId: String
                public func create(
                    _ headers: Svix.API.App.McpEvents.Subscribe.Request.CreateHeaders,
                    _ request: Svix.API.App.McpEvents.Subscribe.Request.Create
                ) async throws(Svix.Failure) -> Svix.McpEventsSubscribeOut { try await self.contract.app.mcpEvents.subscribe.create(appId: self.appId, headers, request) }
            }

            public struct Unsubscribe: Sendable {
                let contract: Svix.API
                let appId: String
                public func create(
                    _ headers: Svix.API.App.McpEvents.Unsubscribe.Request.CreateHeaders,
                    _ request: Svix.API.App.McpEvents.Unsubscribe.Request.Create
                ) async throws(Svix.Failure) -> Svix.McpEventsUnsubscribeOut { try await self.contract.app.mcpEvents.unsubscribe.create(appId: self.appId, headers, request) }
            }
        }

        public struct Msg: Sendable {
            let contract: Svix.API
            let appId: String
            public var batch: Svix.Path.AppStep.Msg.Batch { .init(contract: contract, appId: appId) }
            public var precheck: Svix.Path.AppStep.Msg.Precheck { .init(contract: contract, appId: appId) }
            public var bulkExpunge: Svix.Path.AppStep.Msg.BulkExpunge { .init(contract: contract, appId: appId) }
            public var search: Svix.Path.AppStep.Msg.Search { .init(contract: contract, appId: appId) }
            public var expungeAllContents: Svix.Path.AppStep.Msg.ExpungeAllContents { .init(contract: contract, appId: appId) }
            public func get(
                limit: Int64? = nil,
                iterator: String? = nil,
                channel: String? = nil,
                before: String? = nil,
                after: String? = nil,
                withContent: Bool? = nil,
                tag: String? = nil,
                eventTypes: [String]? = nil
            ) async throws(Svix.Failure) -> Svix.ListResponseMessageOut {
                try await self.contract.app.msg.get(
                    appId: self.appId,
                    Svix.API.App.Msg.Request.GetAppIdQueryQuery(
                        limit: limit,
                        iterator: iterator,
                        channel: channel,
                        before: before,
                        after: after,
                        withContent: withContent,
                        tag: tag,
                        eventTypes: eventTypes
                    )
                )
            }
            public func create(
                _ query: Svix.API.App.Msg.Request.CreateQuery,
                _ headers: Svix.API.App.Msg.Request.CreateHeaders,
                _ request: Svix.API.App.Msg.Request.Create
            ) async throws(Svix.Failure) -> Svix.MessageOut { try await self.contract.app.msg.create(appId: self.appId, query, headers, request) }

            public struct Batch: Sendable {
                let contract: Svix.API
                let appId: String
                public func create(_ headers: Svix.API.App.Msg.Batch.Request.CreateHeaders, _ request: Svix.API.App.Msg.Batch.Request.Create) async throws(Svix.Failure) -> JSON {
                    try await self.contract.app.msg.batch.create(appId: self.appId, headers, request)
                }
            }

            public struct Precheck: Sendable {
                let contract: Svix.API
                let appId: String
                public var active: Svix.Path.AppStep.Msg.Precheck.Active { .init(contract: contract, appId: appId) }

                public struct Active: Sendable {
                    let contract: Svix.API
                    let appId: String
                    public func create(
                        _ headers: Svix.API.App.Msg.Precheck.Active.Request.CreateHeaders,
                        _ request: Svix.API.App.Msg.Precheck.Active.Request.Create
                    ) async throws(Svix.Failure) -> Svix.MessagePrecheckOut { try await self.contract.app.msg.precheck.active.create(appId: self.appId, headers, request) }
                }
            }

            public struct BulkExpunge: Sendable {
                let contract: Svix.API
                let appId: String
                public func create(
                    _ headers: Svix.API.App.Msg.BulkExpunge.Request.CreateHeaders,
                    _ request: Svix.API.App.Msg.BulkExpunge.Request.Create
                ) async throws(Svix.Failure) -> Svix.BulkExpungeContentsOut { try await self.contract.app.msg.bulkExpunge.create(appId: self.appId, headers, request) }
            }

            public struct Search: Sendable {
                let contract: Svix.API
                let appId: String
                public func create(
                    limit: Int64? = nil,
                    iterator: String? = nil,
                    channel: String? = nil,
                    before: String? = nil,
                    after: String? = nil,
                    withContent: Bool? = nil,
                    tag: String? = nil,
                    eventTypes: [String]? = nil
                ) async throws(Svix.Failure) -> Svix.ListResponseMessageOut {
                    try await self.contract.app.msg.search.create(
                        appId: self.appId,
                        Svix.API.App.Msg.Search.Request.Create(
                            limit: limit,
                            iterator: iterator,
                            channel: channel,
                            before: before,
                            after: after,
                            withContent: withContent,
                            tag: tag,
                            eventTypes: eventTypes
                        )
                    )
                }
            }

            public struct ExpungeAllContents: Sendable {
                let contract: Svix.API
                let appId: String
                public func create(idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.ExpungeAllContentsOut {
                    try await self.contract.app.msg.expungeAllContents.create(appId: self.appId, Svix.API.App.Msg.ExpungeAllContents.Request.CreateHeaders(idempotencyKey: idempotencyKey))
                }
            }
        }

        public struct Events: Sendable {
            let contract: Svix.API
            let appId: String
            public func get(
                limit: Int64? = nil,
                iterator: String? = nil,
                eventTypes: [String]? = nil,
                channels: [String]? = nil,
                after: String? = nil
            ) async throws(Svix.Failure) -> Svix.MessageEventsOut {
                try await self.contract.app.events.get(
                    appId: self.appId,
                    Svix.API.App.Events.Request.GetQuery(limit: limit, iterator: iterator, eventTypes: eventTypes, channels: channels, after: after)
                )
            }
        }

        public struct Attempt: Sendable {
            let contract: Svix.API
            let appId: String
            public var endpoint: Svix.Path.AppStep.Attempt.Endpoint { .init(contract: contract, appId: appId) }
            public var msg: Svix.Path.AppStep.Attempt.Msg { .init(contract: contract, appId: appId) }
            public func endpoint(_ endpointId: String) -> Svix.Path.AppStep.Attempt.EndpointStep { .init(contract: contract, appId: appId, endpointId: endpointId) }
            public func msg(_ msgId: String) -> Svix.Path.AppStep.Attempt.MsgStep { .init(contract: contract, appId: appId, msgId: msgId) }

            public struct Endpoint: Sendable {
                let contract: Svix.API
                let appId: String
            }

            public struct Msg: Sendable {
                let contract: Svix.API
                let appId: String
            }

            public struct EndpointStep: Sendable {
                let contract: Svix.API
                let appId: String
                let endpointId: String
                public var count: Svix.Path.AppStep.Attempt.EndpointStep.Count { .init(contract: contract, appId: appId, endpointId: endpointId) }
                public func get(
                    limit: Int64? = nil,
                    iterator: String? = nil,
                    status: Int64? = nil,
                    statusCodeClass: Int64? = nil,
                    channel: String? = nil,
                    tag: String? = nil,
                    before: String? = nil,
                    after: String? = nil,
                    withContent: Bool? = nil,
                    withMsg: Bool? = nil,
                    expandedStatuses: Bool? = nil,
                    eventTypes: [String]? = nil
                ) async throws(Svix.Failure) -> Svix.ListResponseMessageAttemptOut {
                    try await self.contract.app.attempt.endpoint.get(
                        appId: self.appId,
                        endpointId: self.endpointId,
                        Svix.API.App.Attempt.Endpoint.Request.GetQuery(
                            limit: limit,
                            iterator: iterator,
                            status: status,
                            statusCodeClass: statusCodeClass,
                            channel: channel,
                            tag: tag,
                            before: before,
                            after: after,
                            withContent: withContent,
                            withMsg: withMsg,
                            expandedStatuses: expandedStatuses,
                            eventTypes: eventTypes
                        )
                    )
                }

                public struct Count: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let endpointId: String
                    public func get(
                        status: Int64? = nil,
                        statusCodeClass: Int64? = nil,
                        channel: String? = nil,
                        tag: String? = nil,
                        before: String? = nil,
                        after: String? = nil,
                        eventTypes: [String]? = nil
                    ) async throws(Svix.Failure) -> Svix.CountOut {
                        try await self.contract.app.attempt.endpoint.count.get(
                            appId: self.appId,
                            endpointId: self.endpointId,
                            Svix.API.App.Attempt.Endpoint.Count.Request.GetQuery(
                                status: status,
                                statusCodeClass: statusCodeClass,
                                channel: channel,
                                tag: tag,
                                before: before,
                                after: after,
                                eventTypes: eventTypes
                            )
                        )
                    }
                }
            }

            public struct MsgStep: Sendable {
                let contract: Svix.API
                let appId: String
                let msgId: String
                public func get(
                    limit: Int64? = nil,
                    iterator: String? = nil,
                    status: Int64? = nil,
                    statusCodeClass: Int64? = nil,
                    channel: String? = nil,
                    tag: String? = nil,
                    endpointId: String? = nil,
                    before: String? = nil,
                    after: String? = nil,
                    withContent: Bool? = nil,
                    expandedStatuses: Bool? = nil,
                    eventTypes: [String]? = nil
                ) async throws(Svix.Failure) -> Svix.ListResponseMessageAttemptOut {
                    try await self.contract.app.attempt.msg.get(
                        appId: self.appId,
                        msgId: self.msgId,
                        Svix.API.App.Attempt.Msg.Request.GetQuery(
                            limit: limit,
                            iterator: iterator,
                            status: status,
                            statusCodeClass: statusCodeClass,
                            channel: channel,
                            tag: tag,
                            endpointId: endpointId,
                            before: before,
                            after: after,
                            withContent: withContent,
                            expandedStatuses: expandedStatuses,
                            eventTypes: eventTypes
                        )
                    )
                }
            }
        }

        public struct Integration: Sendable {
            let contract: Svix.API
            let appId: String
            public func get(
                limit: Int64? = nil,
                iterator: String? = nil,
                order: Svix.API.App.Integration.Request.GetAppIdQueryQuery.Order? = nil
            ) async throws(Svix.Failure) -> Svix.ListResponseIntegrationOut {
                try await self.contract.app.integration.get(appId: self.appId, Svix.API.App.Integration.Request.GetAppIdQueryQuery(limit: limit, iterator: iterator, order: order))
            }
            public func create(_ headers: Svix.API.App.Integration.Request.CreateHeaders, _ request: Svix.API.App.Integration.Request.Create) async throws(Svix.Failure) -> Svix.IntegrationOut {
                try await self.contract.app.integration.create(appId: self.appId, headers, request)
            }
        }

        public struct Autoconfig: Sendable {
            let contract: Svix.API
            let appId: String
            public func get(
                status: Svix.API.App.Autoconfig.Request.GetAppIdQueryQuery.Status? = nil,
                endpId: String? = nil,
                destId: String? = nil
            ) async throws(Svix.Failure) -> Svix.ListResponseAutoConfigSubscriptionOut {
                try await self.contract.app.autoconfig.get(appId: self.appId, Svix.API.App.Autoconfig.Request.GetAppIdQueryQuery(status: status, endpId: endpId, destId: destId))
            }
            public func create(_ headers: Svix.API.App.Autoconfig.Request.CreateHeaders, _ request: Svix.API.App.Autoconfig.Request.Create) async throws(Svix.Failure) -> Svix.AutoConfigOut {
                try await self.contract.app.autoconfig.create(appId: self.appId, headers, request)
            }
        }

        public struct Destination: Sendable {
            let contract: Svix.API
            let appId: String
            public func get(
                limit: Int64? = nil,
                iterator: String? = nil,
                order: Svix.API.App.Destination.Request.GetAppIdQueryQuery.Order? = nil
            ) async throws(Svix.Failure) -> Svix.ListResponseDestinationOut {
                try await self.contract.app.destination.get(appId: self.appId, Svix.API.App.Destination.Request.GetAppIdQueryQuery(limit: limit, iterator: iterator, order: order))
            }
            public func create(_ headers: Svix.API.App.Destination.Request.CreateHeaders, _ request: Svix.API.App.Destination.Request.Create) async throws(Svix.Failure) -> Svix.DestinationOut {
                try await self.contract.app.destination.create(appId: self.appId, headers, request)
            }
        }

        public struct Poller: Sendable {
            let contract: Svix.API
            let appId: String
            public func callAsFunction(_ sinkId: String) -> Svix.Path.AppStep.Poller.Item { .init(contract: contract, appId: appId, sinkId: sinkId) }

            public struct Item: Sendable {
                let contract: Svix.API
                let appId: String
                let sinkId: String
                public var consumer: Svix.Path.AppStep.Poller.Item.Consumer { .init(contract: contract, appId: appId, sinkId: sinkId) }
                public func consumer(_ consumerId: String) -> Svix.Path.AppStep.Poller.Item.ConsumerStep { .init(contract: contract, appId: appId, sinkId: sinkId, consumerId: consumerId) }
                public func get(
                    limit: Int64? = nil,
                    iterator: String? = nil,
                    eventType: String? = nil,
                    channel: String? = nil,
                    after: String? = nil
                ) async throws(Svix.Failure) -> Svix.PollingEndpointOut {
                    try await self.contract.app.poller.get(
                        appId: self.appId,
                        sinkId: self.sinkId,
                        Svix.API.App.Poller.Request.GetQuery(limit: limit, iterator: iterator, eventType: eventType, channel: channel, after: after)
                    )
                }

                public struct Consumer: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let sinkId: String
                }

                public struct ConsumerStep: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let sinkId: String
                    let consumerId: String
                    public func seek(
                        _ headers: Svix.API.App.Poller.Consumer.Request.SeekHeaders,
                        _ request: Svix.API.App.Poller.Consumer.Request.Seek
                    ) async throws(Svix.Failure) -> Svix.PollingEndpointConsumerSeekOut {
                        try await self.contract.app.poller.consumer.seek(appId: self.appId, sinkId: self.sinkId, consumerId: self.consumerId, headers, request)
                    }
                    public func get(limit: Int64? = nil, iterator: String? = nil) async throws(Svix.Failure) -> Svix.PollingEndpointOut {
                        try await self.contract.app.poller.consumer.get(
                            appId: self.appId,
                            sinkId: self.sinkId,
                            consumerId: self.consumerId,
                            Svix.API.App.Poller.Consumer.Request.GetQuery(limit: limit, iterator: iterator)
                        )
                    }
                }
            }
        }

        public struct PollingEndpoint: Sendable {
            let contract: Svix.API
            let appId: String
            public func callAsFunction(_ sinkId: String) -> Svix.Path.AppStep.PollingEndpoint.Item { .init(contract: contract, appId: appId, sinkId: sinkId) }

            public struct Item: Sendable {
                let contract: Svix.API
                let appId: String
                let sinkId: String
                public var consumer: Svix.Path.AppStep.PollingEndpoint.Item.Consumer { .init(contract: contract, appId: appId, sinkId: sinkId) }
                public func consumer(_ consumerId: String) -> Svix.Path.AppStep.PollingEndpoint.Item.ConsumerStep { .init(contract: contract, appId: appId, sinkId: sinkId, consumerId: consumerId) }

                public struct Consumer: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let sinkId: String
                }

                public struct ConsumerStep: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let sinkId: String
                    let consumerId: String
                    public func get(
                        limit: Int64? = nil,
                        leaseDurationMs: Int64? = nil,
                        startingPosition: Svix.API.App.PollingEndpoint.Consumer.Request.GetQuery.StartingPosition? = nil
                    ) async throws(Svix.Failure) -> Svix.PollerV2PollOut {
                        try await self.contract.app.pollingEndpoint.consumer.get(
                            appId: self.appId,
                            sinkId: self.sinkId,
                            consumerId: self.consumerId,
                            Svix.API.App.PollingEndpoint.Consumer.Request.GetQuery(limit: limit, leaseDurationMs: leaseDurationMs, startingPosition: startingPosition)
                        )
                    }
                    public func commit(
                        _ headers: Svix.API.App.PollingEndpoint.Consumer.Request.CommitHeaders,
                        _ request: Svix.API.App.PollingEndpoint.Consumer.Request.Commit
                    ) async throws(Svix.Failure) { try await self.contract.app.pollingEndpoint.consumer.commit(appId: self.appId, sinkId: self.sinkId, consumerId: self.consumerId, headers, request) }
                }
            }
        }

        public struct Inbound: Sendable {
            let contract: Svix.API
            let appId: String
            public var rotateUrl: Svix.Path.AppStep.Inbound.RotateUrl { .init(contract: contract, appId: appId) }

            public struct RotateUrl: Sendable {
                let contract: Svix.API
                let appId: String
                public func create(idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.RotatedUrlOut {
                    try await self.contract.app.inbound.rotateUrl.create(appId: self.appId, Svix.API.App.Inbound.RotateUrl.Request.CreateHeaders(idempotencyKey: idempotencyKey))
                }
            }
        }

        public struct EndpointStep: Sendable {
            let contract: Svix.API
            let appId: String
            let endpointId: String
            public var connector: Svix.Path.AppStep.EndpointStep.Connector { .init(contract: contract, appId: appId, endpointId: endpointId) }
            public var settingsInternal: Svix.Path.AppStep.EndpointStep.SettingsInternal { .init(contract: contract, appId: appId, endpointId: endpointId) }
            public var secret: Svix.Path.AppStep.EndpointStep.Secret { .init(contract: contract, appId: appId, endpointId: endpointId) }
            public var headers: Svix.Path.AppStep.EndpointStep.Headers { .init(contract: contract, appId: appId, endpointId: endpointId) }
            public var transformation: Svix.Path.AppStep.EndpointStep.Transformation { .init(contract: contract, appId: appId, endpointId: endpointId) }
            public var oauth: Svix.Path.AppStep.EndpointStep.Oauth { .init(contract: contract, appId: appId, endpointId: endpointId) }
            public var ca: Svix.Path.AppStep.EndpointStep.Ca { .init(contract: contract, appId: appId, endpointId: endpointId) }
            public var mtls: Svix.Path.AppStep.EndpointStep.Mtls { .init(contract: contract, appId: appId, endpointId: endpointId) }
            public var stats: Svix.Path.AppStep.EndpointStep.Stats { .init(contract: contract, appId: appId, endpointId: endpointId) }
            public var attemptStats: Svix.Path.AppStep.EndpointStep.AttemptStats { .init(contract: contract, appId: appId, endpointId: endpointId) }
            public var rateLimitStatus: Svix.Path.AppStep.EndpointStep.RateLimitStatus { .init(contract: contract, appId: appId, endpointId: endpointId) }
            public var autoConfig: Svix.Path.AppStep.EndpointStep.AutoConfig { .init(contract: contract, appId: appId, endpointId: endpointId) }
            public var msg: Svix.Path.AppStep.EndpointStep.Msg { .init(contract: contract, appId: appId, endpointId: endpointId) }
            public func get() async throws(Svix.Failure) -> Svix.EndpointOut { try await self.contract.app.endpoint.get(appId: self.appId, endpointId: self.endpointId) }
            public func replace(
                url: String,
                description: String? = nil,
                throttleRate: Int64? = nil,
                uid: String? = nil,
                disabled: Bool? = nil,
                eventTypes: [String]? = nil,
                channels: [String]? = nil,
                channelsQuery: String? = nil,
                metadata: [String: String]? = nil
            ) async throws(Svix.Failure) -> Svix.EndpointOut {
                try await self.contract.app.endpoint.replace(
                    appId: self.appId,
                    endpointId: self.endpointId,
                    Svix.API.App.Endpoint.Request.Replace(
                        url: url,
                        description: description,
                        throttleRate: throttleRate,
                        uid: uid,
                        disabled: disabled,
                        eventTypes: eventTypes,
                        channels: channels,
                        channelsQuery: channelsQuery,
                        metadata: metadata
                    )
                )
            }
            public func update(
                description: String? = nil,
                throttleRate: Int64? = nil,
                uid: String? = nil,
                url: String? = nil,
                disabled: Bool? = nil,
                eventTypes: [String]? = nil,
                channels: [String]? = nil,
                channelsQuery: String? = nil,
                metadata: [String: String]? = nil
            ) async throws(Svix.Failure) -> Svix.EndpointOut {
                try await self.contract.app.endpoint.update(
                    appId: self.appId,
                    endpointId: self.endpointId,
                    Svix.API.App.Endpoint.Request.Update(
                        description: description,
                        throttleRate: throttleRate,
                        uid: uid,
                        url: url,
                        disabled: disabled,
                        eventTypes: eventTypes,
                        channels: channels,
                        channelsQuery: channelsQuery,
                        metadata: metadata
                    )
                )
            }
            public func delete() async throws(Svix.Failure) { try await self.contract.app.endpoint.delete(appId: self.appId, endpointId: self.endpointId) }
            public func cancelMsgs(_ headers: Svix.API.App.Endpoint.Request.CancelMsgsHeaders, _ request: Svix.API.App.Endpoint.Request.CancelMsgs) async throws(Svix.Failure) {
                try await self.contract.app.endpoint.cancelMsgs(appId: self.appId, endpointId: self.endpointId, headers, request)
            }
            public func replayMissing(
                _ headers: Svix.API.App.Endpoint.Request.ReplayMissingHeaders,
                _ request: Svix.API.App.Endpoint.Request.ReplayMissing
            ) async throws(Svix.Failure) -> Svix.ReplayOut { try await self.contract.app.endpoint.replayMissing(appId: self.appId, endpointId: self.endpointId, headers, request) }
            public func bulkReplay(_ headers: Svix.API.App.Endpoint.Request.BulkReplayHeaders, _ request: Svix.API.App.Endpoint.Request.BulkReplay) async throws(Svix.Failure) -> Svix.ReplayOut {
                try await self.contract.app.endpoint.bulkReplay(appId: self.appId, endpointId: self.endpointId, headers, request)
            }
            public func recover(_ headers: Svix.API.App.Endpoint.Request.RecoverHeaders, _ request: Svix.API.App.Endpoint.Request.Recover) async throws(Svix.Failure) -> Svix.RecoverOut {
                try await self.contract.app.endpoint.recover(appId: self.appId, endpointId: self.endpointId, headers, request)
            }
            public func sendExample(_ headers: Svix.API.App.Endpoint.Request.SendExampleHeaders, _ request: Svix.API.App.Endpoint.Request.SendExample) async throws(Svix.Failure) -> Svix.MessageOut {
                try await self.contract.app.endpoint.sendExample(appId: self.appId, endpointId: self.endpointId, headers, request)
            }

            public struct Connector: Sendable {
                let contract: Svix.API
                let appId: String
                let endpointId: String
                public var oauth: Svix.Path.AppStep.EndpointStep.Connector.Oauth { .init(contract: contract, appId: appId, endpointId: endpointId) }
                public func get() async throws(Svix.Failure) -> Svix.ConnectorOut { try await self.contract.app.endpoint.connector.get(appId: self.appId, endpointId: self.endpointId) }

                public struct Oauth: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let endpointId: String
                    public var hubspot: Svix.Path.AppStep.EndpointStep.Connector.Oauth.Hubspot { .init(contract: contract, appId: appId, endpointId: endpointId) }

                    public struct Hubspot: Sendable {
                        let contract: Svix.API
                        let appId: String
                        let endpointId: String
                        public func replace(refreshToken: String) async throws(Svix.Failure) {
                            try await self.contract.app.endpoint.connector.oauth.hubspot.replace(
                                appId: self.appId,
                                endpointId: self.endpointId,
                                Svix.API.App.Endpoint.Connector.Oauth.Hubspot.Request.Replace(refreshToken: refreshToken)
                            )
                        }
                    }
                }
            }

            public struct SettingsInternal: Sendable {
                let contract: Svix.API
                let appId: String
                let endpointId: String
                public func get() async throws(Svix.Failure) -> Svix.EndpointSettings { try await self.contract.app.endpoint.settingsInternal.get(appId: self.appId, endpointId: self.endpointId) }
                public func update(
                    responseTimeout: Int64? = nil,
                    disableEndpointOnFailureCount: Int64? = nil,
                    skipAutoDisableOnFailure: Bool? = nil
                ) async throws(Svix.Failure) -> Svix.EndpointSettings {
                    try await self.contract.app.endpoint.settingsInternal.update(
                        appId: self.appId,
                        endpointId: self.endpointId,
                        Svix.API.App.Endpoint.SettingsInternal.Request.Update(
                            responseTimeout: responseTimeout,
                            disableEndpointOnFailureCount: disableEndpointOnFailureCount,
                            skipAutoDisableOnFailure: skipAutoDisableOnFailure
                        )
                    )
                }
            }

            public struct Secret: Sendable {
                let contract: Svix.API
                let appId: String
                let endpointId: String
                public var rotate: Svix.Path.AppStep.EndpointStep.Secret.Rotate { .init(contract: contract, appId: appId, endpointId: endpointId) }
                public func get() async throws(Svix.Failure) -> Svix.EndpointSecretOut { try await self.contract.app.endpoint.secret.get(appId: self.appId, endpointId: self.endpointId) }

                public struct Rotate: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let endpointId: String
                    public func create(
                        _ headers: Svix.API.App.Endpoint.Secret.Rotate.Request.CreateHeaders,
                        _ request: Svix.API.App.Endpoint.Secret.Rotate.Request.Create
                    ) async throws(Svix.Failure) -> Svix.EndpointSecretOut {
                        try await self.contract.app.endpoint.secret.rotate.create(appId: self.appId, endpointId: self.endpointId, headers, request)
                    }
                }
            }

            public struct Headers: Sendable {
                let contract: Svix.API
                let appId: String
                let endpointId: String
                public func get() async throws(Svix.Failure) -> Svix.EndpointHeadersOut { try await self.contract.app.endpoint.headers.get(appId: self.appId, endpointId: self.endpointId) }
                public func replace(headers: [String: String]) async throws(Svix.Failure) {
                    try await self.contract.app.endpoint.headers.replace(appId: self.appId, endpointId: self.endpointId, Svix.API.App.Endpoint.Headers.Request.Replace(headers: headers))
                }
                public func update(headers: [String: String], deleteHeaders: [String]? = nil) async throws(Svix.Failure) {
                    try await self.contract.app.endpoint.headers.update(
                        appId: self.appId,
                        endpointId: self.endpointId,
                        Svix.API.App.Endpoint.Headers.Request.Update(headers: headers, deleteHeaders: deleteHeaders)
                    )
                }
            }

            public struct Transformation: Sendable {
                let contract: Svix.API
                let appId: String
                let endpointId: String
                public var simulate: Svix.Path.AppStep.EndpointStep.Transformation.Simulate { .init(contract: contract, appId: appId, endpointId: endpointId) }
                public func get() async throws(Svix.Failure) -> Svix.EndpointTransformationOut {
                    try await self.contract.app.endpoint.transformation.get(appId: self.appId, endpointId: self.endpointId)
                }
                public func update(code: String? = nil, enabled: Bool? = nil, variables: [String: String]? = nil) async throws(Svix.Failure) {
                    try await self.contract.app.endpoint.transformation.update(
                        appId: self.appId,
                        endpointId: self.endpointId,
                        Svix.API.App.Endpoint.Transformation.Request.Update(code: code, enabled: enabled, variables: variables)
                    )
                }

                public struct Simulate: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let endpointId: String
                    public func create(
                        _ headers: Svix.API.App.Endpoint.Transformation.Simulate.Request.CreateHeaders,
                        _ request: Svix.API.App.Endpoint.Transformation.Simulate.Request.Create
                    ) async throws(Svix.Failure) -> Svix.TransformationSimulateOut {
                        try await self.contract.app.endpoint.transformation.simulate.create(appId: self.appId, endpointId: self.endpointId, headers, request)
                    }
                }
            }

            public struct Oauth: Sendable {
                let contract: Svix.API
                let appId: String
                let endpointId: String
                public func get() async throws(Svix.Failure) -> Svix.EndpointOauthOut { try await self.contract.app.endpoint.oauth.get(appId: self.appId, endpointId: self.endpointId) }
                public func replace(
                    grantType: Svix.API.App.Endpoint.Oauth.Request.Replace.GrantType,
                    authMethod: Svix.API.App.Endpoint.Oauth.Request.Replace.AuthMethod,
                    clientId: String,
                    tokenUrl: String,
                    jwtParams: Svix.ClientSecretJwtParamsIn? = nil,
                    clientSecret: String? = nil,
                    scopes: [String]? = nil,
                    extraParams: [String: String]? = nil,
                    refreshToken: String? = nil,
                    extraHeaders: [String: String]? = nil
                ) async throws(Svix.Failure) {
                    try await self.contract.app.endpoint.oauth.replace(
                        appId: self.appId,
                        endpointId: self.endpointId,
                        Svix.API.App.Endpoint.Oauth.Request.Replace(
                            grantType: grantType,
                            authMethod: authMethod,
                            clientId: clientId,
                            tokenUrl: tokenUrl,
                            jwtParams: jwtParams,
                            clientSecret: clientSecret,
                            scopes: scopes,
                            extraParams: extraParams,
                            refreshToken: refreshToken,
                            extraHeaders: extraHeaders
                        )
                    )
                }
                public func delete() async throws(Svix.Failure) { try await self.contract.app.endpoint.oauth.delete(appId: self.appId, endpointId: self.endpointId) }
            }

            public struct Ca: Sendable {
                let contract: Svix.API
                let appId: String
                let endpointId: String
                public func get() async throws(Svix.Failure) -> Svix.EndpointServerCaOut { try await self.contract.app.endpoint.ca.get(appId: self.appId, endpointId: self.endpointId) }
                public func replace(cert: String? = nil) async throws(Svix.Failure) {
                    try await self.contract.app.endpoint.ca.replace(appId: self.appId, endpointId: self.endpointId, Svix.API.App.Endpoint.Ca.Request.Replace(cert: cert))
                }
            }

            public struct Mtls: Sendable {
                let contract: Svix.API
                let appId: String
                let endpointId: String
                public func get() async throws(Svix.Failure) -> Svix.EndpointMtlsOut { try await self.contract.app.endpoint.mtls.get(appId: self.appId, endpointId: self.endpointId) }
                public func replace(identity: String) async throws(Svix.Failure) {
                    try await self.contract.app.endpoint.mtls.replace(appId: self.appId, endpointId: self.endpointId, Svix.API.App.Endpoint.Mtls.Request.Replace(identity: identity))
                }
                public func delete() async throws(Svix.Failure) { try await self.contract.app.endpoint.mtls.delete(appId: self.appId, endpointId: self.endpointId) }
            }

            public struct Stats: Sendable {
                let contract: Svix.API
                let appId: String
                let endpointId: String
                public func get(since: String? = nil, until: String? = nil) async throws(Svix.Failure) -> Svix.EndpointStats {
                    try await self.contract.app.endpoint.stats.get(appId: self.appId, endpointId: self.endpointId, Svix.API.App.Endpoint.Stats.Request.GetQuery(since: since, until: until))
                }
            }

            public struct AttemptStats: Sendable {
                let contract: Svix.API
                let appId: String
                let endpointId: String
                public func get(since: String? = nil, until: String? = nil) async throws(Svix.Failure) -> Svix.EndpointAttemptStats {
                    try await self.contract.app.endpoint.attemptStats.get(
                        appId: self.appId,
                        endpointId: self.endpointId,
                        Svix.API.App.Endpoint.AttemptStats.Request.GetQuery(since: since, until: until)
                    )
                }
            }

            public struct RateLimitStatus: Sendable {
                let contract: Svix.API
                let appId: String
                let endpointId: String
                public func get() async throws(Svix.Failure) -> Svix.EndpointThrottleRateStatusOut {
                    try await self.contract.app.endpoint.rateLimitStatus.get(appId: self.appId, endpointId: self.endpointId)
                }
            }

            public struct AutoConfig: Sendable {
                let contract: Svix.API
                let appId: String
                let endpointId: String
                public var rotate: Svix.Path.AppStep.EndpointStep.AutoConfig.Rotate { .init(contract: contract, appId: appId, endpointId: endpointId) }
                public func get() async throws(Svix.Failure) -> Svix.AutoConfigCensoredOut { try await self.contract.app.endpoint.autoConfig.get(appId: self.appId, endpointId: self.endpointId) }
                public func replace(endpoint: Svix.EndpointIn? = nil, sink: Svix.AutoConfigSinkType? = nil) async throws(Svix.Failure) -> Svix.EndpointOut {
                    try await self.contract.app.endpoint.autoConfig.replace(
                        appId: self.appId,
                        endpointId: self.endpointId,
                        Svix.API.App.Endpoint.AutoConfig.Request.Replace(endpoint: endpoint, sink: sink)
                    )
                }

                public struct Rotate: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let endpointId: String
                    public func create(
                        _ headers: Svix.API.App.Endpoint.AutoConfig.Rotate.Request.CreateHeaders,
                        _ request: Svix.API.App.Endpoint.AutoConfig.Rotate.Request.Create
                    ) async throws(Svix.Failure) -> Svix.AutoConfigV1Out {
                        try await self.contract.app.endpoint.autoConfig.rotate.create(appId: self.appId, endpointId: self.endpointId, headers, request)
                    }
                }
            }

            public struct Msg: Sendable {
                let contract: Svix.API
                let appId: String
                let endpointId: String
                public var testAttempt: Svix.Path.AppStep.EndpointStep.Msg.TestAttempt { .init(contract: contract, appId: appId, endpointId: endpointId) }
                public func get(
                    limit: Int64? = nil,
                    iterator: String? = nil,
                    channel: String? = nil,
                    tag: String? = nil,
                    status: Int64? = nil,
                    before: String? = nil,
                    after: String? = nil,
                    withContent: Bool? = nil,
                    expandedStatuses: Bool? = nil,
                    eventTypes: [String]? = nil
                ) async throws(Svix.Failure) -> Svix.ListResponseEndpointMessageOut {
                    try await self.contract.app.endpoint.msg.get(
                        appId: self.appId,
                        endpointId: self.endpointId,
                        Svix.API.App.Endpoint.Msg.Request.GetQuery(
                            limit: limit,
                            iterator: iterator,
                            channel: channel,
                            tag: tag,
                            status: status,
                            before: before,
                            after: after,
                            withContent: withContent,
                            expandedStatuses: expandedStatuses,
                            eventTypes: eventTypes
                        )
                    )
                }

                public struct TestAttempt: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let endpointId: String
                    public func create(
                        _ headers: Svix.API.App.Endpoint.Msg.TestAttempt.Request.CreateHeaders,
                        _ request: Svix.API.App.Endpoint.Msg.TestAttempt.Request.Create
                    ) async throws(Svix.Failure) -> Svix.MessageAttemptOut {
                        try await self.contract.app.endpoint.msg.testAttempt.create(appId: self.appId, endpointId: self.endpointId, headers, request)
                    }
                }
            }
        }

        public struct MsgStep: Sendable {
            let contract: Svix.API
            let appId: String
            let msgId: String
            public var content: Svix.Path.AppStep.MsgStep.Content { .init(contract: contract, appId: appId, msgId: msgId) }
            public var raw: Svix.Path.AppStep.MsgStep.Raw { .init(contract: contract, appId: appId, msgId: msgId) }
            public var endpoint: Svix.Path.AppStep.MsgStep.Endpoint { .init(contract: contract, appId: appId, msgId: msgId) }
            public var attempt: Svix.Path.AppStep.MsgStep.Attempt { .init(contract: contract, appId: appId, msgId: msgId) }
            public func endpoint(_ endpointId: String) -> Svix.Path.AppStep.MsgStep.EndpointStep { .init(contract: contract, appId: appId, msgId: msgId, endpointId: endpointId) }
            public func attempt(_ attemptId: String) -> Svix.Path.AppStep.MsgStep.AttemptStep { .init(contract: contract, appId: appId, msgId: msgId, attemptId: attemptId) }
            public func get(withContent: Bool? = nil) async throws(Svix.Failure) -> Svix.MessageOut {
                try await self.contract.app.msg.get(appId: self.appId, msgId: self.msgId, Svix.API.App.Msg.Request.GetAppIdMsgIdQuery(withContent: withContent))
            }

            public struct Content: Sendable {
                let contract: Svix.API
                let appId: String
                let msgId: String
                public func delete() async throws(Svix.Failure) { try await self.contract.app.msg.content.delete(appId: self.appId, msgId: self.msgId) }
            }

            public struct Raw: Sendable {
                let contract: Svix.API
                let appId: String
                let msgId: String
                public func get() async throws(Svix.Failure) -> Svix.MessageRawPayloadOut { try await self.contract.app.msg.raw.get(appId: self.appId, msgId: self.msgId) }
            }

            public struct Endpoint: Sendable {
                let contract: Svix.API
                let appId: String
                let msgId: String
                public func get(limit: Int64? = nil, iterator: String? = nil) async throws(Svix.Failure) -> Svix.ListResponseMessageEndpointOut {
                    try await self.contract.app.msg.endpoint.get(appId: self.appId, msgId: self.msgId, Svix.API.App.Msg.Endpoint.Request.GetQuery(limit: limit, iterator: iterator))
                }
            }

            public struct Attempt: Sendable {
                let contract: Svix.API
                let appId: String
                let msgId: String
            }

            public struct EndpointStep: Sendable {
                let contract: Svix.API
                let appId: String
                let msgId: String
                let endpointId: String
                public func resend(idempotencyKey: String? = nil) async throws(Svix.Failure) -> JSON {
                    try await self.contract.app.msg.endpoint.resend(
                        appId: self.appId,
                        msgId: self.msgId,
                        endpointId: self.endpointId,
                        Svix.API.App.Msg.Endpoint.Request.ResendHeaders(idempotencyKey: idempotencyKey)
                    )
                }
            }

            public struct AttemptStep: Sendable {
                let contract: Svix.API
                let appId: String
                let msgId: String
                let attemptId: String
                public var headers: Svix.Path.AppStep.MsgStep.AttemptStep.Headers { .init(contract: contract, appId: appId, msgId: msgId, attemptId: attemptId) }
                public var content: Svix.Path.AppStep.MsgStep.AttemptStep.Content { .init(contract: contract, appId: appId, msgId: msgId, attemptId: attemptId) }
                public func get(expandedStatuses: Bool? = nil) async throws(Svix.Failure) -> Svix.MessageAttemptOut {
                    try await self.contract.app.msg.attempt.get(
                        appId: self.appId,
                        msgId: self.msgId,
                        attemptId: self.attemptId,
                        Svix.API.App.Msg.Attempt.Request.GetQuery(expandedStatuses: expandedStatuses)
                    )
                }

                public struct Headers: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let msgId: String
                    let attemptId: String
                    public func get() async throws(Svix.Failure) -> Svix.MessageAttemptHeadersOut {
                        try await self.contract.app.msg.attempt.headers.get(appId: self.appId, msgId: self.msgId, attemptId: self.attemptId)
                    }
                }

                public struct Content: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let msgId: String
                    let attemptId: String
                    public func delete() async throws(Svix.Failure) { try await self.contract.app.msg.attempt.content.delete(appId: self.appId, msgId: self.msgId, attemptId: self.attemptId) }
                }
            }
        }

        public struct Integ: Sendable {
            let contract: Svix.API
            let appId: String
            let integId: String
            public var key: Svix.Path.AppStep.Integ.Key { .init(contract: contract, appId: appId, integId: integId) }
            public func get() async throws(Svix.Failure) -> Svix.IntegrationOut { try await self.contract.app.integration.get(appId: self.appId, integId: self.integId) }
            public func replace(name: String, featureFlags: [String]? = nil) async throws(Svix.Failure) -> Svix.IntegrationOut {
                try await self.contract.app.integration.replace(appId: self.appId, integId: self.integId, Svix.API.App.Integration.Request.Replace(name: name, featureFlags: featureFlags))
            }
            public func delete() async throws(Svix.Failure) { try await self.contract.app.integration.delete(appId: self.appId, integId: self.integId) }

            public struct Key: Sendable {
                let contract: Svix.API
                let appId: String
                let integId: String
                public var rotate: Svix.Path.AppStep.Integ.Key.Rotate { .init(contract: contract, appId: appId, integId: integId) }

                public struct Rotate: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let integId: String
                    public func create(idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.IntegrationKeyOut {
                        try await self.contract.app.integration.key.rotate.create(
                            appId: self.appId,
                            integId: self.integId,
                            Svix.API.App.Integration.Key.Rotate.Request.CreateHeaders(idempotencyKey: idempotencyKey)
                        )
                    }
                }
            }
        }

        public struct AutoconfigStep: Sendable {
            let contract: Svix.API
            let appId: String
            let autoconfigId: String
            public var endpoint: Svix.Path.AppStep.AutoconfigStep.Endpoint { .init(contract: contract, appId: appId, autoconfigId: autoconfigId) }
            public var destination: Svix.Path.AppStep.AutoconfigStep.Destination { .init(contract: contract, appId: appId, autoconfigId: autoconfigId) }
            public func get() async throws(Svix.Failure) -> Svix.AutoConfigSubscriptionOut { try await self.contract.app.autoconfig.get(appId: self.appId, autoconfigId: self.autoconfigId) }
            public func delete() async throws(Svix.Failure) { try await self.contract.app.autoconfig.delete(appId: self.appId, autoconfigId: self.autoconfigId) }
            public func rotate(_ headers: Svix.API.App.Autoconfig.Request.RotateHeaders, _ request: Svix.API.App.Autoconfig.Request.Rotate) async throws(Svix.Failure) -> Svix.AutoConfigOut {
                try await self.contract.app.autoconfig.rotate(appId: self.appId, autoconfigId: self.autoconfigId, headers, request)
            }

            public struct Endpoint: Sendable {
                let contract: Svix.API
                let appId: String
                let autoconfigId: String
                public func replace(
                    url: String,
                    description: String? = nil,
                    throttleRate: Int64? = nil,
                    uid: String? = nil,
                    disabled: Bool? = nil,
                    eventTypes: [String]? = nil,
                    channels: [String]? = nil,
                    channelsQuery: String? = nil,
                    secret: String? = nil,
                    metadata: [String: String]? = nil,
                    headers: [String: String]? = nil
                ) async throws(Svix.Failure) -> Svix.EndpointOut {
                    try await self.contract.app.autoconfig.endpoint.replace(
                        appId: self.appId,
                        autoconfigId: self.autoconfigId,
                        Svix.API.App.Autoconfig.Endpoint.Request.Replace(
                            url: url,
                            description: description,
                            throttleRate: throttleRate,
                            uid: uid,
                            disabled: disabled,
                            eventTypes: eventTypes,
                            channels: channels,
                            channelsQuery: channelsQuery,
                            secret: secret,
                            metadata: metadata,
                            headers: headers
                        )
                    )
                }
            }

            public struct Destination: Sendable {
                let contract: Svix.API
                let appId: String
                let autoconfigId: String
                public func replace(
                    uid: String? = nil,
                    status: Svix.API.App.Autoconfig.Destination.Request.Replace.Status? = nil,
                    batchSize: Int64? = nil,
                    maxWaitSecs: Int64? = nil,
                    eventTypes: [String]? = nil,
                    channels: [String]? = nil,
                    metadata: [String: String]? = nil
                ) async throws(Svix.Failure) -> Svix.DestinationOut {
                    try await self.contract.app.autoconfig.destination.replace(
                        appId: self.appId,
                        autoconfigId: self.autoconfigId,
                        Svix.API.App.Autoconfig.Destination.Request.Replace(
                            uid: uid,
                            status: status,
                            batchSize: batchSize,
                            maxWaitSecs: maxWaitSecs,
                            eventTypes: eventTypes,
                            channels: channels,
                            metadata: metadata
                        )
                    )
                }
            }
        }

        public struct DestinationStep: Sendable {
            let contract: Svix.API
            let appId: String
            let destinationId: String
            public var transformation: Svix.Path.AppStep.DestinationStep.Transformation { .init(contract: contract, appId: appId, destinationId: destinationId) }
            public var secret: Svix.Path.AppStep.DestinationStep.Secret { .init(contract: contract, appId: appId, destinationId: destinationId) }
            public var headers: Svix.Path.AppStep.DestinationStep.Headers { .init(contract: contract, appId: appId, destinationId: destinationId) }
            public var lastAckedEvent: Svix.Path.AppStep.DestinationStep.LastAckedEvent { .init(contract: contract, appId: appId, destinationId: destinationId) }
            public var nextEvent: Svix.Path.AppStep.DestinationStep.NextEvent { .init(contract: contract, appId: appId, destinationId: destinationId) }
            public var attempt: Svix.Path.AppStep.DestinationStep.Attempt { .init(contract: contract, appId: appId, destinationId: destinationId) }
            public var pollingEndpoint: Svix.Path.AppStep.DestinationStep.PollingEndpoint { .init(contract: contract, appId: appId, destinationId: destinationId) }
            public func attempt(_ attemptId: String) -> Svix.Path.AppStep.DestinationStep.AttemptStep { .init(contract: contract, appId: appId, destinationId: destinationId, attemptId: attemptId) }
            public func get() async throws(Svix.Failure) -> Svix.DestinationOut { try await self.contract.app.destination.get(appId: self.appId, destinationId: self.destinationId) }
            public func replace(
                uid: String? = nil,
                status: Svix.API.App.Destination.Request.Replace.Status? = nil,
                batchSize: Int64? = nil,
                maxWaitSecs: Int64? = nil,
                eventTypes: [String]? = nil,
                channels: [String]? = nil,
                metadata: [String: String]? = nil
            ) async throws(Svix.Failure) -> Svix.DestinationOut {
                try await self.contract.app.destination.replace(
                    appId: self.appId,
                    destinationId: self.destinationId,
                    Svix.API.App.Destination.Request.Replace(uid: uid, status: status, batchSize: batchSize, maxWaitSecs: maxWaitSecs, eventTypes: eventTypes, channels: channels, metadata: metadata)
                )
            }
            public func update(
                uid: String? = nil,
                status: Svix.API.App.Destination.Request.Update.Status? = nil,
                batchSize: Int64? = nil,
                maxWaitSecs: Int64? = nil,
                eventTypes: [String]? = nil,
                channels: [String]? = nil,
                metadata: [String: String]? = nil
            ) async throws(Svix.Failure) -> Svix.DestinationOut {
                try await self.contract.app.destination.update(
                    appId: self.appId,
                    destinationId: self.destinationId,
                    Svix.API.App.Destination.Request.Update(uid: uid, status: status, batchSize: batchSize, maxWaitSecs: maxWaitSecs, eventTypes: eventTypes, channels: channels, metadata: metadata)
                )
            }
            public func delete() async throws(Svix.Failure) { try await self.contract.app.destination.delete(appId: self.appId, destinationId: self.destinationId) }
            public func sendExample(_ headers: Svix.API.App.Destination.Request.SendExampleHeaders, _ request: Svix.API.App.Destination.Request.SendExample) async throws(Svix.Failure) -> JSON {
                try await self.contract.app.destination.sendExample(appId: self.appId, destinationId: self.destinationId, headers, request)
            }
            public func forceRetry(idempotencyKey: String? = nil) async throws(Svix.Failure) {
                try await self.contract.app.destination.forceRetry(
                    appId: self.appId,
                    destinationId: self.destinationId,
                    Svix.API.App.Destination.Request.ForceRetryHeaders(idempotencyKey: idempotencyKey)
                )
            }
            public func skip(
                _ query: Svix.API.App.Destination.Request.SkipQuery,
                _ headers: Svix.API.App.Destination.Request.SkipHeaders,
                _ request: Svix.API.App.Destination.Request.Skip
            ) async throws(Svix.Failure) { try await self.contract.app.destination.skip(appId: self.appId, destinationId: self.destinationId, query, headers, request) }

            public struct Transformation: Sendable {
                let contract: Svix.API
                let appId: String
                let destinationId: String
                public func get() async throws(Svix.Failure) -> Svix.DestinationTransformationOut {
                    try await self.contract.app.destination.transformation.get(appId: self.appId, destinationId: self.destinationId)
                }
                public func update(code: String? = nil) async throws(Svix.Failure) -> JSON {
                    try await self.contract.app.destination.transformation.update(
                        appId: self.appId,
                        destinationId: self.destinationId,
                        Svix.API.App.Destination.Transformation.Request.Update(code: code)
                    )
                }
            }

            public struct Secret: Sendable {
                let contract: Svix.API
                let appId: String
                let destinationId: String
                public var rotate: Svix.Path.AppStep.DestinationStep.Secret.Rotate { .init(contract: contract, appId: appId, destinationId: destinationId) }
                public func get() async throws(Svix.Failure) -> Svix.DestinationSecretOut { try await self.contract.app.destination.secret.get(appId: self.appId, destinationId: self.destinationId) }

                public struct Rotate: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let destinationId: String
                    public func create(
                        _ headers: Svix.API.App.Destination.Secret.Rotate.Request.CreateHeaders,
                        _ request: Svix.API.App.Destination.Secret.Rotate.Request.Create
                    ) async throws(Svix.Failure) -> Svix.DestinationSecretRotateOut {
                        try await self.contract.app.destination.secret.rotate.create(appId: self.appId, destinationId: self.destinationId, headers, request)
                    }
                }
            }

            public struct Headers: Sendable {
                let contract: Svix.API
                let appId: String
                let destinationId: String
                public func get() async throws(Svix.Failure) -> Svix.EndpointHeadersOut { try await self.contract.app.destination.headers.get(appId: self.appId, destinationId: self.destinationId) }
                public func update(headers: [String: String]) async throws(Svix.Failure) -> Svix.EndpointHeadersOut {
                    try await self.contract.app.destination.headers.update(appId: self.appId, destinationId: self.destinationId, Svix.API.App.Destination.Headers.Request.Update(headers: headers))
                }
            }

            public struct LastAckedEvent: Sendable {
                let contract: Svix.API
                let appId: String
                let destinationId: String
                public func get() async throws(Svix.Failure) -> Svix.EventOut { try await self.contract.app.destination.lastAckedEvent.get(appId: self.appId, destinationId: self.destinationId) }
            }

            public struct NextEvent: Sendable {
                let contract: Svix.API
                let appId: String
                let destinationId: String
                public func get() async throws(Svix.Failure) -> Svix.EventOut { try await self.contract.app.destination.nextEvent.get(appId: self.appId, destinationId: self.destinationId) }
            }

            public struct Attempt: Sendable {
                let contract: Svix.API
                let appId: String
                let destinationId: String
                public func get(
                    limit: Int64? = nil,
                    iterator: String? = nil,
                    status: Int64? = nil,
                    before: String? = nil,
                    after: String? = nil,
                    withContent: Bool? = nil
                ) async throws(Svix.Failure) -> Svix.ListResponseDestinationAttemptOut {
                    try await self.contract.app.destination.attempt.get(
                        appId: self.appId,
                        destinationId: self.destinationId,
                        Svix.API.App.Destination.Attempt.Request.GetAppIdDestinationIdQueryQuery(
                            limit: limit,
                            iterator: iterator,
                            status: status,
                            before: before,
                            after: after,
                            withContent: withContent
                        )
                    )
                }
            }

            public struct PollingEndpoint: Sendable {
                let contract: Svix.API
                let appId: String
                let destinationId: String
                public var token: Svix.Path.AppStep.DestinationStep.PollingEndpoint.Token { .init(contract: contract, appId: appId, destinationId: destinationId) }

                public struct Token: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let destinationId: String
                    public var rotate: Svix.Path.AppStep.DestinationStep.PollingEndpoint.Token.Rotate { .init(contract: contract, appId: appId, destinationId: destinationId) }
                    public func get() async throws(Svix.Failure) -> Svix.ApiTokenOut {
                        try await self.contract.app.destination.pollingEndpoint.token.get(appId: self.appId, destinationId: self.destinationId)
                    }

                    public struct Rotate: Sendable {
                        let contract: Svix.API
                        let appId: String
                        let destinationId: String
                        public func create(
                            _ headers: Svix.API.App.Destination.PollingEndpoint.Token.Rotate.Request.CreateHeaders,
                            _ request: Svix.API.App.Destination.PollingEndpoint.Token.Rotate.Request.Create
                        ) async throws(Svix.Failure) -> Svix.ApiTokenOut {
                            try await self.contract.app.destination.pollingEndpoint.token.rotate.create(appId: self.appId, destinationId: self.destinationId, headers, request)
                        }
                    }
                }
            }

            public struct AttemptStep: Sendable {
                let contract: Svix.API
                let appId: String
                let destinationId: String
                let attemptId: String
                public func get() async throws(Svix.Failure) -> Svix.DestinationAttemptOut {
                    try await self.contract.app.destination.attempt.get(appId: self.appId, destinationId: self.destinationId, attemptId: self.attemptId)
                }
            }
        }
    }
}
