import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Interface
import JSON
import Svix
import Svix_Test_Support
import Testing

extension Svix.API {
    @Suite
    struct Test {
        @Suite
        struct Unit {}
    }
}

extension Svix.API.Test.Unit {
    static let headers = Svix.API.App.Msg.Request.CreateHeaders(idempotencyKey: "key-1")

    static let message = Svix.API.App.Msg.Request.Create(eventType: "user.signup", payload: ["email": "test@example.com"], eventId: "unique-identifier", channels: ["project_123", "group_2"])

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: String) -> Svix.API {
        Svix.API(sending: { _ in HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:))) })
    }

    static func create(on svix: Svix.API) async throws(Svix.Failure) -> Svix.MessageOut {
        try await svix.app.msg.create(appId: "app_1", .init(), Self.headers, Self.message)
    }

    @Test
    func `a message is printed as a POST of JSON below its application`() throws {
        let call = Svix.API.Call.app(.msg(.create(.init(appId: "app_1", .init(), Self.headers, Self.message))))
        let request = try Svix.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/api/v1/app/app_1/msg")
        #expect(request.headers[.init(unchecked: "idempotency-key")].first?.text == "key-1")
        #expect(try Svix.API.Laws.reads(call))
    }

    @Test(.timeLimit(.minutes(1)))
    func `the message of the description's example reads`() async throws {
        let body =
            #"{"eventId":"unique-identifier","eventType":"user.signup","payload":{"type":"user.created","email":"test@example.com"},"channels":["project_123","group_2"],"id":"msg_1srOrx2ZWZBpBUvZwXKQmoEYga2","timestamp":"2026-12-25T00:00:00Z"}"#

        let message = try await Self.create(on: Self.answering(.accepted, body))

        #expect(message.id == "msg_1srOrx2ZWZBpBUvZwXKQmoEYga2")
        #expect(message.eventType == "user.signup")
        #expect(message.channels == ["project_123", "group_2"])
        #expect(message.payload["email"] == "test@example.com")
    }

    @Test(.timeLimit(.minutes(1)))
    func `the application of the description's example is written and read back`() async throws {
        let call = Svix.API.Call.app(.create(.init(.init(), .init(), .init(name: "My first application", uid: "unique-identifier"))))
        let request = try Svix.API.router.request(for: call)

        #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"name":"My first application","uid":"unique-identifier"}"#)
        #expect(try Svix.API.Laws.reads(call))

        let body =
            #"{"uid":"unique-identifier","name":"My first application","id":"app_1srOrx2ZWZBpBUvZwXKQmoEYga2","createdAt":"2026-12-25T00:00:00Z","updatedAt":"2026-12-25T00:00:00Z","metadata":{}}"#
        let application = try await Self.answering(.ok, body).app.get(appId: "unique-identifier")

        #expect(application.id == "app_1srOrx2ZWZBpBUvZwXKQmoEYga2")
        #expect(application.name == "My first application")
    }

    @Test(
        .timeLimit(.minutes(1)),
        arguments: [
            (status: IETF.RFC.`9110`.Status.unauthorized, body: #"{"code":"authentication_failed","detail":"Invalid token"}"#, reason: "Invalid token"),
            (status: IETF.RFC.`9110`.Status.unprocessableContent, body: #"{"detail":[{"loc":["body","name"],"msg":"field required","type":"value_error.missing"}]}"#, reason: "field required"),
        ]
    )
    func `a refusal gives Svix's words as the reason`(status: IETF.RFC.`9110`.Status, body: String, reason: String) async {
        let svix = Self.answering(status, body)

        await #expect(throws: Svix.Failure.refused(status, reason: reason)) {
            _ = try await Self.create(on: svix)
        }
    }
}
