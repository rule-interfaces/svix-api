public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticSearchConfigOut: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var refresh: Bool
        public var operation: Svix.ElasticSearchConfigOut.Operation

        public init(indexName: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, refresh: Bool, operation: Svix.ElasticSearchConfigOut.Operation) {
            self.indexName = indexName
            self.url = url
            self.refresh = refresh
            self.operation = operation
        }
    }
}

extension Svix.ElasticSearchConfigOut.Operation {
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

extension Svix.ElasticSearchConfigOut {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case index
        case create
        case other(String)
    }
}
