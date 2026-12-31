#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Svix_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("SvixContracts2.EventType.List.All.Get.route", expected: 2) { Benchmark.consume(SvixContracts2.EventType.List.All.Get.route) }
            Self.record("SvixContracts2.EventType.Export.OpenapiJson.Get.route", expected: 2) { Benchmark.consume(SvixContracts2.EventType.Export.OpenapiJson.Get.route) }
            Self.record("SvixContracts2.EventType.Export.Openapi.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.EventType.Export.Openapi.Create.route) }
            Self.record("SvixContracts2.EventType.Import.Openapi.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.EventType.Import.Openapi.Create.route) }
            Self.record("SvixContracts2.EventType.RetrySchedule.Get.route", expected: 3) { Benchmark.consume(SvixContracts2.EventType.RetrySchedule.Get.route) }
            Self.record("SvixContracts2.EventType.RetrySchedule.Replace.route", expected: 3) { Benchmark.consume(SvixContracts2.EventType.RetrySchedule.Replace.route) }
            Self.record("SvixContracts2.EventType.GetQuery.route", expected: 2) { Benchmark.consume(SvixContracts2.EventType.GetQuery.route) }
            Self.record("SvixContracts2.EventType.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.EventType.Create.route) }
            Self.record("SvixContracts2.EventType.GetEventTypeName.route", expected: 2) { Benchmark.consume(SvixContracts2.EventType.GetEventTypeName.route) }
            Self.record("SvixContracts2.EventType.Replace.route", expected: 2) { Benchmark.consume(SvixContracts2.EventType.Replace.route) }
            Self.record("SvixContracts2.EventType.Update.route", expected: 2) { Benchmark.consume(SvixContracts2.EventType.Update.route) }
            Self.record("SvixContracts2.EventType.Delete.route", expected: 2) { Benchmark.consume(SvixContracts2.EventType.Delete.route) }
            Self.record("SvixContracts2.Environment.Settings.Get.route", expected: 2) { Benchmark.consume(SvixContracts2.Environment.Settings.Get.route) }
            Self.record("SvixContracts2.Environment.Export.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.Environment.Export.Create.route) }
            Self.record("SvixContracts2.Environment.Import.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.Environment.Import.Create.route) }
            Self.record("SvixContracts2.Stats.Usage.EventTypes.Replace.route", expected: 2) { Benchmark.consume(SvixContracts2.Stats.Usage.EventTypes.Replace.route) }
            Self.record("SvixContracts2.Stats.Usage.App.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.Stats.Usage.App.Create.route) }
            Self.record("SvixContracts2.Stats.Endpoint.Count.Get.route", expected: 2) { Benchmark.consume(SvixContracts2.Stats.Endpoint.Count.Get.route) }
            Self.record("SvixContracts2.Stats.App.Ep.Attempt.Get.route", expected: 4) { Benchmark.consume(SvixContracts2.Stats.App.Ep.Attempt.Get.route) }
            Self.record("SvixContracts2.Stats.App.Attempt.Get.route", expected: 3) { Benchmark.consume(SvixContracts2.Stats.App.Attempt.Get.route) }
            Self.record("SvixContracts2.BackgroundTask.GetQuery.route", expected: 2) { Benchmark.consume(SvixContracts2.BackgroundTask.GetQuery.route) }
            Self.record("SvixContracts2.BackgroundTask.GetTaskId.route", expected: 2) { Benchmark.consume(SvixContracts2.BackgroundTask.GetTaskId.route) }
            Self.record("SvixContracts2.Stream.EventType.GetQuery.route", expected: 2) { Benchmark.consume(SvixContracts2.Stream.EventType.GetQuery.route) }
            Self.record("SvixContracts2.Stream.EventType.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.Stream.EventType.Create.route) }
            Self.record("SvixContracts2.Stream.EventType.GetName.route", expected: 2) { Benchmark.consume(SvixContracts2.Stream.EventType.GetName.route) }
            Self.record("SvixContracts2.Stream.EventType.Replace.route", expected: 2) { Benchmark.consume(SvixContracts2.Stream.EventType.Replace.route) }
            Self.record("SvixContracts2.Stream.EventType.Update.route", expected: 2) { Benchmark.consume(SvixContracts2.Stream.EventType.Update.route) }
            Self.record("SvixContracts2.Stream.EventType.Delete.route", expected: 2) { Benchmark.consume(SvixContracts2.Stream.EventType.Delete.route) }
            Self.record("SvixContracts2.Stream.Sink.Events.Get.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.Sink.Events.Get.route) }
            Self.record("SvixContracts2.Stream.Sink.LastAckedEvent.Get.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.Sink.LastAckedEvent.Get.route) }
            Self.record("SvixContracts2.Stream.Sink.NextEvent.Get.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.Sink.NextEvent.Get.route) }
            Self.record("SvixContracts2.Stream.Sink.Transformation.Get.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.Sink.Transformation.Get.route) }
            Self.record("SvixContracts2.Stream.Sink.Transformation.Update.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.Sink.Transformation.Update.route) }
            Self.record("SvixContracts2.Stream.Sink.Secret.Rotate.Create.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.Sink.Secret.Rotate.Create.route) }
            Self.record("SvixContracts2.Stream.Sink.Secret.Get.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.Sink.Secret.Get.route) }
            Self.record("SvixContracts2.Stream.Sink.Headers.Get.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.Sink.Headers.Get.route) }
            Self.record("SvixContracts2.Stream.Sink.Headers.Update.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.Sink.Headers.Update.route) }
            Self.record("SvixContracts2.Stream.Sink.Attempt.GetStreamIdSinkIdQuery.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.Sink.Attempt.GetStreamIdSinkIdQuery.route) }
            Self.record("SvixContracts2.Stream.Sink.Attempt.GetStreamIdSinkIdAttemptId.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.Sink.Attempt.GetStreamIdSinkIdAttemptId.route) }
            Self.record("SvixContracts2.Stream.Sink.GetStreamIdQuery.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.Sink.GetStreamIdQuery.route) }
            Self.record("SvixContracts2.Stream.Sink.Create.route", expected: 3) { Benchmark.consume(SvixContracts2.Stream.Sink.Create.route) }
            Self.record("SvixContracts2.Stream.Sink.GetStreamIdSinkId.route", expected: 3) { Benchmark.consume(SvixContracts2.Stream.Sink.GetStreamIdSinkId.route) }
            Self.record("SvixContracts2.Stream.Sink.Replace.route", expected: 3) { Benchmark.consume(SvixContracts2.Stream.Sink.Replace.route) }
            Self.record("SvixContracts2.Stream.Sink.Update.route", expected: 3) { Benchmark.consume(SvixContracts2.Stream.Sink.Update.route) }
            Self.record("SvixContracts2.Stream.Sink.Delete.route", expected: 3) { Benchmark.consume(SvixContracts2.Stream.Sink.Delete.route) }
            Self.record("SvixContracts2.Stream.Sink.SendExample.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.Sink.SendExample.route) }
            Self.record("SvixContracts2.Stream.Sink.ForceRetry.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.Sink.ForceRetry.route) }
            Self.record("SvixContracts2.Stream.Sink.Skip.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.Sink.Skip.route) }
            Self.record("SvixContracts2.Stream.Events.Latest.Get.route", expected: 3) { Benchmark.consume(SvixContracts2.Stream.Events.Latest.Get.route) }
            Self.record("SvixContracts2.Stream.Events.Run.route", expected: 3) { Benchmark.consume(SvixContracts2.Stream.Events.Run.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("SvixContracts2.Stream.PollingEndpoint.Consumer.Get.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.PollingEndpoint.Consumer.Get.route) }
            Self.record("SvixContracts2.Stream.PollingEndpoint.Consumer.Commit.route", expected: 5) { Benchmark.consume(SvixContracts2.Stream.PollingEndpoint.Consumer.Commit.route) }
            Self.record("SvixContracts2.Stream.Transformations.Simulate.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.Stream.Transformations.Simulate.Create.route) }
            Self.record("SvixContracts2.Stream.Transformations.V2.Simulate.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.Stream.Transformations.V2.Simulate.Create.route) }
            Self.record("SvixContracts2.Stream.AlertEmail.Update.route", expected: 4) { Benchmark.consume(SvixContracts2.Stream.AlertEmail.Update.route) }
            Self.record("SvixContracts2.Stream.GetQuery.route", expected: 2) { Benchmark.consume(SvixContracts2.Stream.GetQuery.route) }
            Self.record("SvixContracts2.Stream.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.Stream.Create.route) }
            Self.record("SvixContracts2.Stream.GetStreamId.route", expected: 3) { Benchmark.consume(SvixContracts2.Stream.GetStreamId.route) }
            Self.record("SvixContracts2.Stream.Replace.route", expected: 2) { Benchmark.consume(SvixContracts2.Stream.Replace.route) }
            Self.record("SvixContracts2.Stream.Update.route", expected: 2) { Benchmark.consume(SvixContracts2.Stream.Update.route) }
            Self.record("SvixContracts2.Stream.Delete.route", expected: 2) { Benchmark.consume(SvixContracts2.Stream.Delete.route) }
            Self.record("SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate.Create.route", expected: 4) {
                Benchmark.consume(SvixContracts2.OperationalWebhook.Endpoint.Secret.Rotate.Create.route)
            }
            Self.record("SvixContracts2.OperationalWebhook.Endpoint.Secret.Get.route", expected: 4) { Benchmark.consume(SvixContracts2.OperationalWebhook.Endpoint.Secret.Get.route) }
            Self.record("SvixContracts2.OperationalWebhook.Endpoint.Headers.Get.route", expected: 4) { Benchmark.consume(SvixContracts2.OperationalWebhook.Endpoint.Headers.Get.route) }
            Self.record("SvixContracts2.OperationalWebhook.Endpoint.Headers.Replace.route", expected: 4) { Benchmark.consume(SvixContracts2.OperationalWebhook.Endpoint.Headers.Replace.route) }
            Self.record("SvixContracts2.OperationalWebhook.Endpoint.GetQuery.route", expected: 3) { Benchmark.consume(SvixContracts2.OperationalWebhook.Endpoint.GetQuery.route) }
            Self.record("SvixContracts2.OperationalWebhook.Endpoint.Create.route", expected: 3) { Benchmark.consume(SvixContracts2.OperationalWebhook.Endpoint.Create.route) }
            Self.record("SvixContracts2.OperationalWebhook.Endpoint.GetEndpointId.route", expected: 3) { Benchmark.consume(SvixContracts2.OperationalWebhook.Endpoint.GetEndpointId.route) }
            Self.record("SvixContracts2.OperationalWebhook.Endpoint.Replace.route", expected: 3) { Benchmark.consume(SvixContracts2.OperationalWebhook.Endpoint.Replace.route) }
            Self.record("SvixContracts2.OperationalWebhook.Endpoint.Delete.route", expected: 3) { Benchmark.consume(SvixContracts2.OperationalWebhook.Endpoint.Delete.route) }
            Self.record("SvixContracts2.Connector.Options.Get.route", expected: 3) { Benchmark.consume(SvixContracts2.Connector.Options.Get.route) }
            Self.record("SvixContracts2.Connector.Options.Replace.route", expected: 3) { Benchmark.consume(SvixContracts2.Connector.Options.Replace.route) }
            Self.record("SvixContracts2.Connector.Simulate.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.Connector.Simulate.Create.route) }
            Self.record("SvixContracts2.Connector.Oauth.Slack.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.Connector.Oauth.Slack.Create.route) }
            Self.record("SvixContracts2.Connector.Oauth.Discord.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.Connector.Oauth.Discord.Create.route) }
            Self.record("SvixContracts2.Connector.Oauth.Hubspot.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.Connector.Oauth.Hubspot.Create.route) }
            Self.record("SvixContracts2.Connector.GetQuery.route", expected: 2) { Benchmark.consume(SvixContracts2.Connector.GetQuery.route) }
            Self.record("SvixContracts2.Connector.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.Connector.Create.route) }
            Self.record("SvixContracts2.Connector.GetConnectorId.route", expected: 2) { Benchmark.consume(SvixContracts2.Connector.GetConnectorId.route) }
            Self.record("SvixContracts2.Connector.Replace.route", expected: 2) { Benchmark.consume(SvixContracts2.Connector.Replace.route) }
            Self.record("SvixContracts2.Connector.Update.route", expected: 2) { Benchmark.consume(SvixContracts2.Connector.Update.route) }
            Self.record("SvixContracts2.Connector.Delete.route", expected: 2) { Benchmark.consume(SvixContracts2.Connector.Delete.route) }
            Self.record("SvixContracts2.Msg.Broadcast.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.Msg.Broadcast.Create.route) }
            Self.record("SvixContracts2.Events.Get.route", expected: 2) { Benchmark.consume(SvixContracts2.Events.Get.route) }
            Self.record("SvixContracts2.Health.Get.route", expected: 2) { Benchmark.consume(SvixContracts2.Health.Get.route) }
            Self.record("SvixContracts2.Ingest.Source.Token.Rotate.Create.route", expected: 3) { Benchmark.consume(SvixContracts2.Ingest.Source.Token.Rotate.Create.route) }
            Self.record("SvixContracts2.Ingest.Source.Log.Get.route", expected: 3) { Benchmark.consume(SvixContracts2.Ingest.Source.Log.Get.route) }
            Self.record("SvixContracts2.Ingest.Source.Endpoint.Secret.Rotate.Create.route", expected: 4) { Benchmark.consume(SvixContracts2.Ingest.Source.Endpoint.Secret.Rotate.Create.route) }
            Self.record("SvixContracts2.Ingest.Source.Endpoint.Secret.Get.route", expected: 4) { Benchmark.consume(SvixContracts2.Ingest.Source.Endpoint.Secret.Get.route) }
            Self.record("SvixContracts2.Ingest.Source.Endpoint.Headers.Get.route", expected: 4) { Benchmark.consume(SvixContracts2.Ingest.Source.Endpoint.Headers.Get.route) }
            Self.record("SvixContracts2.Ingest.Source.Endpoint.Headers.Replace.route", expected: 4) { Benchmark.consume(SvixContracts2.Ingest.Source.Endpoint.Headers.Replace.route) }
            Self.record("SvixContracts2.Ingest.Source.Endpoint.Transformation.Get.route", expected: 4) { Benchmark.consume(SvixContracts2.Ingest.Source.Endpoint.Transformation.Get.route) }
            Self.record("SvixContracts2.Ingest.Source.Endpoint.Transformation.Update.route", expected: 4) { Benchmark.consume(SvixContracts2.Ingest.Source.Endpoint.Transformation.Update.route) }
            Self.record("SvixContracts2.Ingest.Source.Endpoint.GetSourceIdQuery.route", expected: 3) { Benchmark.consume(SvixContracts2.Ingest.Source.Endpoint.GetSourceIdQuery.route) }
            Self.record("SvixContracts2.Ingest.Source.Endpoint.Create.route", expected: 3) { Benchmark.consume(SvixContracts2.Ingest.Source.Endpoint.Create.route) }
            Self.record("SvixContracts2.Ingest.Source.Endpoint.GetSourceIdEndpointId.route", expected: 3) { Benchmark.consume(SvixContracts2.Ingest.Source.Endpoint.GetSourceIdEndpointId.route) }
            Self.record("SvixContracts2.Ingest.Source.Endpoint.Replace.route", expected: 3) { Benchmark.consume(SvixContracts2.Ingest.Source.Endpoint.Replace.route) }
            Self.record("SvixContracts2.Ingest.Source.Endpoint.Delete.route", expected: 3) { Benchmark.consume(SvixContracts2.Ingest.Source.Endpoint.Delete.route) }
            Self.record("SvixContracts2.Ingest.Source.GetQuery.route", expected: 2) { Benchmark.consume(SvixContracts2.Ingest.Source.GetQuery.route) }
            Self.record("SvixContracts2.Ingest.Source.Create.route", expected: 2) { Benchmark.consume(SvixContracts2.Ingest.Source.Create.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("SvixContracts2.Ingest.Source.GetSourceId.route", expected: 2) { Benchmark.consume(SvixContracts2.Ingest.Source.GetSourceId.route) }
            Self.record("SvixContracts2.Ingest.Source.Replace.route", expected: 2) { Benchmark.consume(SvixContracts2.Ingest.Source.Replace.route) }
            Self.record("SvixContracts2.Ingest.Source.Update.route", expected: 2) { Benchmark.consume(SvixContracts2.Ingest.Source.Update.route) }
            Self.record("SvixContracts2.Ingest.Source.Delete.route", expected: 2) { Benchmark.consume(SvixContracts2.Ingest.Source.Delete.route) }
            Self.record("SvixContracts2.Ingest.Source.Dashboard.route", expected: 3) { Benchmark.consume(SvixContracts2.Ingest.Source.Dashboard.route) }
        }
    }
#endif
