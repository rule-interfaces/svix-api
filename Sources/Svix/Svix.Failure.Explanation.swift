public import JSON
public import JSON_Macros

extension Svix.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var code: String?
        public var detail: JSON?

        public init(code: String? = nil, detail: JSON? = nil) {
            self.code = code
            self.detail = detail
        }
    }
}

extension Svix.Failure.Explanation {
    public var reason: String? {
        guard let detail else { return code }
        if let text = Self.text(detail) { return text }
        let messages = (detail.array ?? []).compactMap { Self.text($0["msg"]) }
        return messages.isEmpty ? code : messages.joined(separator: "; ")
    }

    private static func text(_ json: JSON) -> String? {
        do throws(JSON.Error) {
            return try String.coder.parse(json: json)
        } catch {
            return nil
        }
    }
}
