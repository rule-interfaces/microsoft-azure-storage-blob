public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct BlobName: Hashable, Sendable, XML.Coded {
        public var encoded: Bool?
        public var content: String?

        public init(encoded: Bool? = nil, content: String? = nil) {
            self.encoded = encoded
            self.content = content
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobName {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    encoded: try XML.Member(attribute: "Encoded", Bool.markup).optional(in: xml),
                    content: try XML.Member(text: String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(attribute: "Encoded", Bool.markup).write(value.encoded, into: &xml)
                try XML.Member(text: String.markup).write(value.content, into: &xml)
            }
        )
    }
}
