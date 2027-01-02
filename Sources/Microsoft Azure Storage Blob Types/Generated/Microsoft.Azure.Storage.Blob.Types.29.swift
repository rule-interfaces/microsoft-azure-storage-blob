public import XML

extension Microsoft.Azure.Storage.Blob {
    public struct ClearRange: Hashable, Sendable, XML.Coded {
        public var start: Int64
        public var end: Int64

        public init(start: Int64, end: Int64) {
            self.start = start
            self.end = end
        }
    }
}

extension Microsoft.Azure.Storage.Blob.ClearRange {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    start: try XML.Member("Start", Int64.markup).required(in: xml),
                    end: try XML.Member("End", Int64.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Start", Int64.markup).write(value.start, into: &xml)
                try XML.Member("End", Int64.markup).write(value.end, into: &xml)
            }
        )
    }
}
