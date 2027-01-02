public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct SessionCredentials: Hashable, Sendable, XML.Coded {
        public var sessionToken: String?
        public var sessionKey: String?

        public init(sessionToken: String? = nil, sessionKey: String? = nil) {
            self.sessionToken = sessionToken
            self.sessionKey = sessionKey
        }
    }
}

extension Microsoft.Azure.Storage.Blob.SessionCredentials {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    sessionToken: try XML.Member("SessionToken", String.markup).optional(in: xml),
                    sessionKey: try XML.Member("SessionKey", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("SessionToken", String.markup).write(value.sessionToken, into: &xml)
                try XML.Member("SessionKey", String.markup).write(value.sessionKey, into: &xml)
            }
        )
    }
}

extension Microsoft.Azure.Storage.Blob.SessionCredentials: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "sessionToken": sessionToken.map { _ in "hidden" } as Any,
                "sessionKey": sessionKey.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
