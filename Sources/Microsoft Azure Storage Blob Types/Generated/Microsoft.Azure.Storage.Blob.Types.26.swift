public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct BlobLayoutRanges: Hashable, Sendable, XML.Coded {
        public var range: [Microsoft.Azure.Storage.Blob.BlobLayoutRange]?

        public init(range: [Microsoft.Azure.Storage.Blob.BlobLayoutRange]? = nil) {
            self.range = range
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobLayoutRanges {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    range: try XML.Member(each: "Range", Microsoft.Azure.Storage.Blob.BlobLayoutRange.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "Range", Microsoft.Azure.Storage.Blob.BlobLayoutRange.markup).write(value.range, into: &xml)
            }
        )
    }
}
