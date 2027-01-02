public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct DelimitedTextConfiguration: Hashable, Sendable, XML.Coded {
        public var columnSeparator: String?
        public var fieldQuote: String?
        public var recordSeparator: String?
        public var escapeChar: String?
        public var hasHeaders: Bool?

        public init(columnSeparator: String? = nil, fieldQuote: String? = nil, recordSeparator: String? = nil, escapeChar: String? = nil, hasHeaders: Bool? = nil) {
            self.columnSeparator = columnSeparator
            self.fieldQuote = fieldQuote
            self.recordSeparator = recordSeparator
            self.escapeChar = escapeChar
            self.hasHeaders = hasHeaders
        }
    }
}

extension Microsoft.Azure.Storage.Blob.DelimitedTextConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    columnSeparator: try XML.Member("ColumnSeparator", String.markup).optional(in: xml),
                    fieldQuote: try XML.Member("FieldQuote", String.markup).optional(in: xml),
                    recordSeparator: try XML.Member("RecordSeparator", String.markup).optional(in: xml),
                    escapeChar: try XML.Member("EscapeChar", String.markup).optional(in: xml),
                    hasHeaders: try XML.Member("HasHeaders", Bool.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ColumnSeparator", String.markup).write(value.columnSeparator, into: &xml)
                try XML.Member("FieldQuote", String.markup).write(value.fieldQuote, into: &xml)
                try XML.Member("RecordSeparator", String.markup).write(value.recordSeparator, into: &xml)
                try XML.Member("EscapeChar", String.markup).write(value.escapeChar, into: &xml)
                try XML.Member("HasHeaders", Bool.markup).write(value.hasHeaders, into: &xml)
            }
        )
    }
}
