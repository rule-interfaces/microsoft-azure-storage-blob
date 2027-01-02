public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct BlobLayoutEndpoints: Hashable, Sendable, XML.Coded {
        public var endpoint: [Microsoft.Azure.Storage.Blob.BlobLayoutEndpoint]?

        public init(endpoint: [Microsoft.Azure.Storage.Blob.BlobLayoutEndpoint]? = nil) {
            self.endpoint = endpoint
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobLayoutEndpoints {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    endpoint: try XML.Member(each: "Endpoint", Microsoft.Azure.Storage.Blob.BlobLayoutEndpoint.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "Endpoint", Microsoft.Azure.Storage.Blob.BlobLayoutEndpoint.markup).write(value.endpoint, into: &xml)
            }
        )
    }
}
