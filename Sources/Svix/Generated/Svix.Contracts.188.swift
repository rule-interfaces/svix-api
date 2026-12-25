public import JSON

extension Svix.Path {
    public struct StreamStep: Sendable {
        let contract: Svix.API
        let streamId: String
        public var sink: Svix.Path.StreamStep.Sink { .init(contract: contract, streamId: streamId) }
        public var events: Svix.Path.StreamStep.Events { .init(contract: contract, streamId: streamId) }
        public var pollingEndpoint: Svix.Path.StreamStep.PollingEndpoint { .init(contract: contract, streamId: streamId) }
        public var alertEmail: Svix.Path.StreamStep.AlertEmail { .init(contract: contract, streamId: streamId) }
        public func get() async throws(Svix.Failure) -> Svix.StreamOut { try await self.contract.stream.get(streamId: self.streamId) }
        public func replace(name: String, uid: String? = nil, metadata: [String: String]? = nil) async throws(Svix.Failure) -> Svix.StreamOut {
            try await self.contract.stream.replace(streamId: self.streamId, Svix.API.Stream.Request.Replace(name: name, uid: uid, metadata: metadata))
        }
        public func update(description: String? = nil, uid: String? = nil, metadata: [String: String]? = nil) async throws(Svix.Failure) -> Svix.StreamOut {
            try await self.contract.stream.update(streamId: self.streamId, Svix.API.Stream.Request.Update(description: description, uid: uid, metadata: metadata))
        }
        public func delete() async throws(Svix.Failure) { try await self.contract.stream.delete(streamId: self.streamId) }

        public struct Sink: Sendable {
            let contract: Svix.API
            let streamId: String
            public func callAsFunction(_ sinkId: String) -> Svix.Path.StreamStep.Sink.Item { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
            public func get(
                limit: Int64? = nil,
                iterator: String? = nil,
                order: Svix.API.Stream.Sink.Request.GetStreamIdQueryQuery.Order? = nil
            ) async throws(Svix.Failure) -> Svix.ListResponseStreamSinkOut {
                try await self.contract.stream.sink.get(streamId: self.streamId, Svix.API.Stream.Sink.Request.GetStreamIdQueryQuery(limit: limit, iterator: iterator, order: order))
            }
            public func create(_ headers: Svix.API.Stream.Sink.Request.CreateHeaders, _ request: Svix.API.Stream.Sink.Request.Create) async throws(Svix.Failure) -> Svix.StreamSinkOut {
                try await self.contract.stream.sink.create(streamId: self.streamId, headers, request)
            }

            public struct Item: Sendable {
                let contract: Svix.API
                let streamId: String
                let sinkId: String
                public var events: Svix.Path.StreamStep.Sink.Item.Events { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
                public var lastAckedEvent: Svix.Path.StreamStep.Sink.Item.LastAckedEvent { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
                public var nextEvent: Svix.Path.StreamStep.Sink.Item.NextEvent { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
                public var transformation: Svix.Path.StreamStep.Sink.Item.Transformation { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
                public var secret: Svix.Path.StreamStep.Sink.Item.Secret { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
                public var headers: Svix.Path.StreamStep.Sink.Item.Headers { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
                public var attempt: Svix.Path.StreamStep.Sink.Item.Attempt { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
                public func attempt(_ attemptId: String) -> Svix.Path.StreamStep.Sink.Item.AttemptStep { .init(contract: contract, streamId: streamId, sinkId: sinkId, attemptId: attemptId) }
                public func get() async throws(Svix.Failure) -> Svix.StreamSinkOut { try await self.contract.stream.sink.get(streamId: self.streamId, sinkId: self.sinkId) }
                public func replace(
                    uid: String? = nil,
                    status: Svix.API.Stream.Sink.Request.Replace.Status? = nil,
                    batchSize: Int64? = nil,
                    maxWaitSecs: Int64? = nil,
                    eventTypes: [String]? = nil,
                    channels: [String]? = nil,
                    metadata: [String: String]? = nil
                ) async throws(Svix.Failure) -> Svix.StreamSinkOut {
                    try await self.contract.stream.sink.replace(
                        streamId: self.streamId,
                        sinkId: self.sinkId,
                        Svix.API.Stream.Sink.Request.Replace(uid: uid, status: status, batchSize: batchSize, maxWaitSecs: maxWaitSecs, eventTypes: eventTypes, channels: channels, metadata: metadata)
                    )
                }
                public func update(
                    uid: String? = nil,
                    status: Svix.API.Stream.Sink.Request.Update.Status? = nil,
                    batchSize: Int64? = nil,
                    maxWaitSecs: Int64? = nil,
                    eventTypes: [String]? = nil,
                    channels: [String]? = nil,
                    metadata: [String: String]? = nil
                ) async throws(Svix.Failure) -> Svix.StreamSinkOut {
                    try await self.contract.stream.sink.update(
                        streamId: self.streamId,
                        sinkId: self.sinkId,
                        Svix.API.Stream.Sink.Request.Update(uid: uid, status: status, batchSize: batchSize, maxWaitSecs: maxWaitSecs, eventTypes: eventTypes, channels: channels, metadata: metadata)
                    )
                }
                public func delete() async throws(Svix.Failure) { try await self.contract.stream.sink.delete(streamId: self.streamId, sinkId: self.sinkId) }
                public func sendExample(_ headers: Svix.API.Stream.Sink.Request.SendExampleHeaders, _ request: Svix.API.Stream.Sink.Request.SendExample) async throws(Svix.Failure) -> JSON {
                    try await self.contract.stream.sink.sendExample(streamId: self.streamId, sinkId: self.sinkId, headers, request)
                }
                public func forceRetry(idempotencyKey: String? = nil) async throws(Svix.Failure) {
                    try await self.contract.stream.sink.forceRetry(streamId: self.streamId, sinkId: self.sinkId, Svix.API.Stream.Sink.Request.ForceRetryHeaders(idempotencyKey: idempotencyKey))
                }
                public func skip(
                    _ query: Svix.API.Stream.Sink.Request.SkipQuery,
                    _ headers: Svix.API.Stream.Sink.Request.SkipHeaders,
                    _ request: Svix.API.Stream.Sink.Request.Skip
                ) async throws(Svix.Failure) { try await self.contract.stream.sink.skip(streamId: self.streamId, sinkId: self.sinkId, query, headers, request) }

                public struct Events: Sendable {
                    let contract: Svix.API
                    let streamId: String
                    let sinkId: String
                    public func get(limit: Int64? = nil, iterator: String? = nil, after: String? = nil) async throws(Svix.Failure) -> Svix.EventStreamOut {
                        try await self.contract.stream.sink.events.get(
                            streamId: self.streamId,
                            sinkId: self.sinkId,
                            Svix.API.Stream.Sink.Events.Request.GetQuery(limit: limit, iterator: iterator, after: after)
                        )
                    }
                }

                public struct LastAckedEvent: Sendable {
                    let contract: Svix.API
                    let streamId: String
                    let sinkId: String
                    public func get() async throws(Svix.Failure) -> Svix.EventOut { try await self.contract.stream.sink.lastAckedEvent.get(streamId: self.streamId, sinkId: self.sinkId) }
                }

                public struct NextEvent: Sendable {
                    let contract: Svix.API
                    let streamId: String
                    let sinkId: String
                    public func get() async throws(Svix.Failure) -> Svix.EventOut { try await self.contract.stream.sink.nextEvent.get(streamId: self.streamId, sinkId: self.sinkId) }
                }

                public struct Transformation: Sendable {
                    let contract: Svix.API
                    let streamId: String
                    let sinkId: String
                    public func get() async throws(Svix.Failure) -> Svix.SinkTransformationOut { try await self.contract.stream.sink.transformation.get(streamId: self.streamId, sinkId: self.sinkId) }
                    public func update(code: String? = nil) async throws(Svix.Failure) -> JSON {
                        try await self.contract.stream.sink.transformation.update(streamId: self.streamId, sinkId: self.sinkId, Svix.API.Stream.Sink.Transformation.Request.Update(code: code))
                    }
                }

                public struct Secret: Sendable {
                    let contract: Svix.API
                    let streamId: String
                    let sinkId: String
                    public var rotate: Svix.Path.StreamStep.Sink.Item.Secret.Rotate { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
                    public func get() async throws(Svix.Failure) -> Svix.SinkSecretOut { try await self.contract.stream.sink.secret.get(streamId: self.streamId, sinkId: self.sinkId) }

                    public struct Rotate: Sendable {
                        let contract: Svix.API
                        let streamId: String
                        let sinkId: String
                        public func create(
                            _ headers: Svix.API.Stream.Sink.Secret.Rotate.Request.CreateHeaders,
                            _ request: Svix.API.Stream.Sink.Secret.Rotate.Request.Create
                        ) async throws(Svix.Failure) -> Svix.SinkSecretRotateOut {
                            try await self.contract.stream.sink.secret.rotate.create(streamId: self.streamId, sinkId: self.sinkId, headers, request)
                        }
                    }
                }

                public struct Headers: Sendable {
                    let contract: Svix.API
                    let streamId: String
                    let sinkId: String
                    public func get() async throws(Svix.Failure) -> Svix.EndpointHeadersOut { try await self.contract.stream.sink.headers.get(streamId: self.streamId, sinkId: self.sinkId) }
                    public func update(headers: [String: String]) async throws(Svix.Failure) -> Svix.EndpointHeadersOut {
                        try await self.contract.stream.sink.headers.update(streamId: self.streamId, sinkId: self.sinkId, Svix.API.Stream.Sink.Headers.Request.Update(headers: headers))
                    }
                }

                public struct Attempt: Sendable {
                    let contract: Svix.API
                    let streamId: String
                    let sinkId: String
                    public func get(
                        limit: Int64? = nil,
                        iterator: String? = nil,
                        status: Int64? = nil,
                        before: String? = nil,
                        after: String? = nil,
                        withContent: Bool? = nil
                    ) async throws(Svix.Failure) -> Svix.ListResponseSinkAttemptOut {
                        try await self.contract.stream.sink.attempt.get(
                            streamId: self.streamId,
                            sinkId: self.sinkId,
                            Svix.API.Stream.Sink.Attempt.Request.GetStreamIdSinkIdQueryQuery(limit: limit, iterator: iterator, status: status, before: before, after: after, withContent: withContent)
                        )
                    }
                }

                public struct AttemptStep: Sendable {
                    let contract: Svix.API
                    let streamId: String
                    let sinkId: String
                    let attemptId: String
                    public func get() async throws(Svix.Failure) -> Svix.SinkAttemptOut {
                        try await self.contract.stream.sink.attempt.get(streamId: self.streamId, sinkId: self.sinkId, attemptId: self.attemptId)
                    }
                }
            }
        }

        public struct Events: Sendable {
            let contract: Svix.API
            let streamId: String
            public var latest: Svix.Path.StreamStep.Events.Latest { .init(contract: contract, streamId: streamId) }
            public func callAsFunction(
                _ headers: Svix.API.Stream.Events.RequestValues.CallAsFunctionHeaders,
                _ request: Svix.API.Stream.Events.RequestValues.CallAsFunction
            ) async throws(Svix.Failure) -> JSON { try await self.contract.stream.events(streamId: self.streamId, headers, request) }

            public struct Latest: Sendable {
                let contract: Svix.API
                let streamId: String
                public func get(limit: Int64? = nil) async throws(Svix.Failure) -> Svix.LatestEventsOut {
                    try await self.contract.stream.events.latest.get(streamId: self.streamId, Svix.API.Stream.Events.Latest.Request.GetQuery(limit: limit))
                }
            }
        }

        public struct PollingEndpoint: Sendable {
            let contract: Svix.API
            let streamId: String
            public func callAsFunction(_ sinkId: String) -> Svix.Path.StreamStep.PollingEndpoint.Item { .init(contract: contract, streamId: streamId, sinkId: sinkId) }

            public struct Item: Sendable {
                let contract: Svix.API
                let streamId: String
                let sinkId: String
                public var consumer: Svix.Path.StreamStep.PollingEndpoint.Item.Consumer { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
                public func consumer(_ consumerId: String) -> Svix.Path.StreamStep.PollingEndpoint.Item.ConsumerStep {
                    .init(contract: contract, streamId: streamId, sinkId: sinkId, consumerId: consumerId)
                }

                public struct Consumer: Sendable {
                    let contract: Svix.API
                    let streamId: String
                    let sinkId: String
                }

                public struct ConsumerStep: Sendable {
                    let contract: Svix.API
                    let streamId: String
                    let sinkId: String
                    let consumerId: String
                    public func get(
                        limit: Int64? = nil,
                        leaseDurationMs: Int64? = nil,
                        startingPosition: Svix.API.Stream.PollingEndpoint.Consumer.Request.GetQuery.StartingPosition? = nil
                    ) async throws(Svix.Failure) -> Svix.StreamPollerV2PollOut {
                        try await self.contract.stream.pollingEndpoint.consumer.get(
                            streamId: self.streamId,
                            sinkId: self.sinkId,
                            consumerId: self.consumerId,
                            Svix.API.Stream.PollingEndpoint.Consumer.Request.GetQuery(limit: limit, leaseDurationMs: leaseDurationMs, startingPosition: startingPosition)
                        )
                    }
                    public func commit(
                        _ headers: Svix.API.Stream.PollingEndpoint.Consumer.Request.CommitHeaders,
                        _ request: Svix.API.Stream.PollingEndpoint.Consumer.Request.Commit
                    ) async throws(Svix.Failure) {
                        try await self.contract.stream.pollingEndpoint.consumer.commit(streamId: self.streamId, sinkId: self.sinkId, consumerId: self.consumerId, headers, request)
                    }
                }
            }
        }

        public struct AlertEmail: Sendable {
            let contract: Svix.API
            let streamId: String
            public func update(email: String? = nil) async throws(Svix.Failure) {
                try await self.contract.stream.alertEmail.update(streamId: self.streamId, Svix.API.Stream.AlertEmail.Request.Update(email: email))
            }
        }
    }
}
