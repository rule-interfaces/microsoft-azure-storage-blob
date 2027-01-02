public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct SignedIdentifiers: Hashable, Sendable, XML.Coded {
        public var signedIdentifier: [Microsoft.Azure.Storage.Blob.SignedIdentifier]

        public init(signedIdentifier: [Microsoft.Azure.Storage.Blob.SignedIdentifier]) {
            self.signedIdentifier = signedIdentifier
        }
    }
}

extension Microsoft.Azure.Storage.Blob.SignedIdentifiers {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    signedIdentifier: try XML.Member(each: "SignedIdentifier", Microsoft.Azure.Storage.Blob.SignedIdentifier.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(each: "SignedIdentifier", Microsoft.Azure.Storage.Blob.SignedIdentifier.markup).write(value.signedIdentifier, into: &xml)
            }
        )
    }
}
