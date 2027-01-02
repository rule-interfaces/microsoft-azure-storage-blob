public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct BlobPrefix: Hashable, Sendable, XML.Coded {
        public var name: Microsoft.Azure.Storage.Blob.BlobName

        public init(name: Microsoft.Azure.Storage.Blob.BlobName) {
            self.name = name
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobPrefix {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    name: try XML.Member("Name", Microsoft.Azure.Storage.Blob.BlobName.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Name", Microsoft.Azure.Storage.Blob.BlobName.markup).write(value.name, into: &xml)
            }
        )
    }
}
