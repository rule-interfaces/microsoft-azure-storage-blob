public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct BlobLayoutRange: Hashable, Sendable, XML.Coded {
        public var start: Int64
        public var end: Int64
        public var endpointIndex: Int32

        public init(start: Int64, end: Int64, endpointIndex: Int32) {
            self.start = start
            self.end = end
            self.endpointIndex = endpointIndex
        }
    }
}

extension Microsoft.Azure.Storage.Blob.BlobLayoutRange {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    start: try XML.Member(attribute: "Start", Int64.markup).required(in: xml),
                    end: try XML.Member(attribute: "End", Int64.markup).required(in: xml),
                    endpointIndex: try XML.Member(attribute: "EndpointIndex", Int32.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member(attribute: "Start", Int64.markup).write(value.start, into: &xml)
                try XML.Member(attribute: "End", Int64.markup).write(value.end, into: &xml)
                try XML.Member(attribute: "EndpointIndex", Int32.markup).write(value.endpointIndex, into: &xml)
            }
        )
    }
}
