public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct ArrowConfiguration: Hashable, Sendable, XML.Coded {
        public var schema: [Microsoft.Azure.Storage.Blob.ArrowField]

        public init(schema: [Microsoft.Azure.Storage.Blob.ArrowField]) {
            self.schema = schema
        }
    }
}

extension Microsoft.Azure.Storage.Blob.ArrowConfiguration {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    schema: try XML.Member("Schema", XML.Coder.list("Field", Microsoft.Azure.Storage.Blob.ArrowField.markup)).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Schema", XML.Coder.list("Field", Microsoft.Azure.Storage.Blob.ArrowField.markup)).write(value.schema, into: &xml)
            }
        )
    }
}
