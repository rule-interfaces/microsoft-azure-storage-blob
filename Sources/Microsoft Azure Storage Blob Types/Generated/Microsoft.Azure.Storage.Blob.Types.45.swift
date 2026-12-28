public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct BlobMetadata: Hashable, Sendable, XML.Coded {
        public var encrypted: String?
        public var additional: [String: String]

        public init(encrypted: String? = nil, additional: [String: String] = [:]) {
            self.encrypted = encrypted
            self.additional = additional
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobMetadata {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    encrypted: try XML.Member(attribute: "Encrypted", String.markup).optional(in: xml),
                    additional: try XML.Coder.dictionary(String.markup).read(xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(attribute: "Encrypted", String.markup).write(value.encrypted, into: &xml)
                try XML.Coder.dictionary(String.markup).write(value.additional, &xml)
            }
        )
    }
}
