public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct QueryFormat: Hashable, Sendable, XML.Coded {
        public var type: Microsoft.Azure.Storage.Blob.QueryFormat.TypeValue
        public var delimitedTextConfiguration: Microsoft.Azure.Storage.Blob.DelimitedTextConfiguration?
        public var jsonTextConfiguration: Microsoft.Azure.Storage.Blob.JsonTextConfiguration?
        public var arrowConfiguration: Microsoft.Azure.Storage.Blob.ArrowConfiguration?
        public var parquetTextConfiguration: XML?

        public init(
            type: Microsoft.Azure.Storage.Blob.QueryFormat.TypeValue,
            delimitedTextConfiguration: Microsoft.Azure.Storage.Blob.DelimitedTextConfiguration? = nil,
            jsonTextConfiguration: Microsoft.Azure.Storage.Blob.JsonTextConfiguration? = nil,
            arrowConfiguration: Microsoft.Azure.Storage.Blob.ArrowConfiguration? = nil,
            parquetTextConfiguration: XML? = nil
        ) {
            self.type = type
            self.delimitedTextConfiguration = delimitedTextConfiguration
            self.jsonTextConfiguration = jsonTextConfiguration
            self.arrowConfiguration = arrowConfiguration
            self.parquetTextConfiguration = parquetTextConfiguration
        }
    }
}

extension Microsoft.Azure.Storage.Blob.QueryFormat.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delimited": .delimited
            case "json": .json
            case "arrow": .arrow
            case "parquet": .parquet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delimited: "delimited"
        case .json: "json"
        case .arrow: "arrow"
        case .parquet: "parquet"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.Storage.Blob.QueryFormat {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    type: try XML.Member("Type", Microsoft.Azure.Storage.Blob.QueryFormat.TypeValue.markup).required(in: xml),
                    delimitedTextConfiguration: try XML.Member("DelimitedTextConfiguration", Microsoft.Azure.Storage.Blob.DelimitedTextConfiguration.markup).optional(in: xml),
                    jsonTextConfiguration: try XML.Member("JsonTextConfiguration", Microsoft.Azure.Storage.Blob.JsonTextConfiguration.markup).optional(in: xml),
                    arrowConfiguration: try XML.Member("ArrowConfiguration", Microsoft.Azure.Storage.Blob.ArrowConfiguration.markup).optional(in: xml),
                    parquetTextConfiguration: try XML.Member("ParquetTextConfiguration", XML.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Type", Microsoft.Azure.Storage.Blob.QueryFormat.TypeValue.markup).write(value.type, into: &xml)
                try XML.Member("DelimitedTextConfiguration", Microsoft.Azure.Storage.Blob.DelimitedTextConfiguration.markup).write(value.delimitedTextConfiguration, into: &xml)
                try XML.Member("JsonTextConfiguration", Microsoft.Azure.Storage.Blob.JsonTextConfiguration.markup).write(value.jsonTextConfiguration, into: &xml)
                try XML.Member("ArrowConfiguration", Microsoft.Azure.Storage.Blob.ArrowConfiguration.markup).write(value.arrowConfiguration, into: &xml)
                try XML.Member("ParquetTextConfiguration", XML.markup).write(value.parquetTextConfiguration, into: &xml)
            }
        )
    }
}

extension Microsoft.Azure.Storage.Blob.QueryFormat {
    public enum TypeValue: Hashable, Sendable, XML.Coded, RawRepresentable, CustomStringConvertible {
        case delimited
        case json
        case arrow
        case parquet
        case other(String)
    }
}
