public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttemptStatisticsResponse: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var period: Svix.AttemptStatisticsResponse.Period
        public var data: Svix.AttemptStatisticsData

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            period: Svix.AttemptStatisticsResponse.Period,
            data: Svix.AttemptStatisticsData
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.period = period
            self.data = data
        }
    }
}

extension Svix.AttemptStatisticsResponse.Period {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OneDay": .oneDay
            case "OneHour": .oneHour
            case "FiveMinutes": .fiveMinutes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneDay: "OneDay"
        case .oneHour: "OneHour"
        case .fiveMinutes: "FiveMinutes"
        case .other(let value): value
        }
    }
}

extension Svix.AttemptStatisticsResponse {
    public enum Period: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneDay
        case oneHour
        case fiveMinutes
        case other(String)
    }
}
