public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct BlobTags: Hashable, Sendable, XML.Coded {
        public var tagSet: [Microsoft.Azure.Storage.Blob.BlobTag]

        public init(tagSet: [Microsoft.Azure.Storage.Blob.BlobTag]) {
            self.tagSet = tagSet
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobTags {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    tagSet: try XML.Member("TagSet", XML.Coder.list("Tag", Microsoft.Azure.Storage.Blob.BlobTag.markup)).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("TagSet", XML.Coder.list("Tag", Microsoft.Azure.Storage.Blob.BlobTag.markup)).write(value.tagSet, into: &xml)
            }
        )
    }
}
