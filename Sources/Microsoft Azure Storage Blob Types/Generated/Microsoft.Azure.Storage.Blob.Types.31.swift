public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct SignedIdentifier: Hashable, Sendable, XML.Coded {
        public var id: String
        public var accessPolicy: Microsoft.Azure.Storage.Blob.AccessPolicy?

        public init(id: String, accessPolicy: Microsoft.Azure.Storage.Blob.AccessPolicy? = nil) {
            self.id = id
            self.accessPolicy = accessPolicy
        }
    }
}

extension Microsoft.Azure.Storage.Blob.SignedIdentifier {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    id: try XML.Member("Id", String.markup).required(in: xml),
                    accessPolicy: try XML.Member("AccessPolicy", Microsoft.Azure.Storage.Blob.AccessPolicy.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Id", String.markup).write(value.id, into: &xml)
                try XML.Member("AccessPolicy", Microsoft.Azure.Storage.Blob.AccessPolicy.markup).write(value.accessPolicy, into: &xml)
            }
        )
    }
}
