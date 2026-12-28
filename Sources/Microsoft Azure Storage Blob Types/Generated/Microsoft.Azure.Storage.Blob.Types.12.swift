public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct CreateSessionResponse: Hashable, Sendable, XML.Coded {
        public var id: String?
        public var expiration: String?
        public var authenticationType: String?
        public var credentials: Microsoft.Azure.Storage.Blob.SessionCredentials?

        public init(id: String? = nil, expiration: String? = nil, authenticationType: String? = nil, credentials: Microsoft.Azure.Storage.Blob.SessionCredentials? = nil) {
            self.id = id
            self.expiration = expiration
            self.authenticationType = authenticationType
            self.credentials = credentials
        }
    }
}

extension Microsoft.Azure.Storage.Blob.CreateSessionResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    id: try XML.Member("Id", String.markup).optional(in: xml),
                    expiration: try XML.Member("Expiration", String.markup).optional(in: xml),
                    authenticationType: try XML.Member("AuthenticationType", String.markup).optional(in: xml),
                    credentials: try XML.Member("Credentials", Microsoft.Azure.Storage.Blob.SessionCredentials.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Id", String.markup).write(value.id, into: &xml)
                try XML.Member("Expiration", String.markup).write(value.expiration, into: &xml)
                try XML.Member("AuthenticationType", String.markup).write(value.authenticationType, into: &xml)
                try XML.Member("Credentials", Microsoft.Azure.Storage.Blob.SessionCredentials.markup).write(value.credentials, into: &xml)
            }
        )
    }
}
