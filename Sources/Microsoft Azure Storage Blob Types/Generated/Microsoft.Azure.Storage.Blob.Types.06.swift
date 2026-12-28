public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct QuerySerialization: Hashable, Sendable, XML.Coded {
        public var format: Microsoft.Azure.Storage.Blob.QueryFormat

        public init(format: Microsoft.Azure.Storage.Blob.QueryFormat) {
            self.format = format
        }
    }
}

extension Microsoft.Azure.Storage.Blob.QuerySerialization {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    format: try XML.Member("Format", Microsoft.Azure.Storage.Blob.QueryFormat.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Format", Microsoft.Azure.Storage.Blob.QueryFormat.markup).write(value.format, into: &xml)
            }
        )
    }
}
