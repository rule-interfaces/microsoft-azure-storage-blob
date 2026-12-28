public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct BlobHierarchyList: Hashable, Sendable, XML.Coded {
        public var blob: [Microsoft.Azure.Storage.Blob.BlobItem]
        public var blobPrefix: [Microsoft.Azure.Storage.Blob.BlobPrefix]?

        public init(blob: [Microsoft.Azure.Storage.Blob.BlobItem], blobPrefix: [Microsoft.Azure.Storage.Blob.BlobPrefix]? = nil) {
            self.blob = blob
            self.blobPrefix = blobPrefix
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobHierarchyList {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    blob: try XML.Member(each: "Blob", Microsoft.Azure.Storage.Blob.BlobItem.markup).required(in: xml),
                    blobPrefix: try XML.Member(each: "BlobPrefix", Microsoft.Azure.Storage.Blob.BlobPrefix.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "Blob", Microsoft.Azure.Storage.Blob.BlobItem.markup).write(value.blob, into: &xml)
                try XML.Member(each: "BlobPrefix", Microsoft.Azure.Storage.Blob.BlobPrefix.markup).write(value.blobPrefix, into: &xml)
            }
        )
    }
}
