public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct JsonTextConfiguration: Hashable, Sendable, XML.Coded {
        public var recordSeparator: String?

        public init(recordSeparator: String? = nil) {
            self.recordSeparator = recordSeparator
        }
    }
}

extension Microsoft.Azure.Storage.Blob.JsonTextConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    recordSeparator: try XML.Member("RecordSeparator", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("RecordSeparator", String.markup).write(value.recordSeparator, into: &xml)
            }
        )
    }
}
