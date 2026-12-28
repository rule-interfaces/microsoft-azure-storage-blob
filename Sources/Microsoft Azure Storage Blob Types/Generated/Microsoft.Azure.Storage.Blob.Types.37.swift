public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct BlobLayoutEndpoint: Hashable, Sendable, XML.Coded {
        public var index: Int32
        public var value: String

        public init(index: Int32, value: String) {
            self.index = index
            self.value = value
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobLayoutEndpoint {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    index: try XML.Member(attribute: "Index", Int32.markup).required(in: xml),
                    value: try XML.Member(attribute: "Value", String.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(attribute: "Index", Int32.markup).write(value.index, into: &xml)
                try XML.Member(attribute: "Value", String.markup).write(value.value, into: &xml)
            }
        )
    }
}
