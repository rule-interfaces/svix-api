public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticSearchConfigPatch: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("apiKey")
        public var apiKey: String?
        public var refresh: Bool?
        public var operation: Svix.ElasticSearchConfigPatch.Operation?

        public init(
            indexName: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            apiKey: String? = nil,
            refresh: Bool? = nil,
            operation: Svix.ElasticSearchConfigPatch.Operation? = nil
        ) {
            self.indexName = indexName
            self.url = url
            self.apiKey = apiKey
            self.refresh = refresh
            self.operation = operation
        }
    }
}

extension Svix.ElasticSearchConfigPatch.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "index": .index
            case "create": .create
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .index: "index"
        case .create: "create"
        case .other(let value): value
        }
    }
}

extension Svix.ElasticSearchConfigPatch {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case index
        case create
        case other(String)
    }
}
